package space.mai.mai_household.wear

import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import java.time.LocalDate

class WatchContentTest {
    private val today = LocalDate.of(2026, 10, 12)

    // Frei erfundener Beispielhaushalt.
    private val snapshot = JSONObject(
        """
        {
          "v": 1,
          "labels": {
            "chores": "Aufgaben heute", "choresEmpty": "Nichts fällig",
            "overdue": "Überfällig",
            "laundry": "Wäsche", "laundryEmpty": "Keine Wäsche unterwegs",
            "laundryReadyToHang": "Aufhängen", "laundryReadyToPutAway": "Wegräumen",
            "laundryWashingUntil": "Wäscht bis %s", "laundryDryingUntil": "Trocknet bis %s",
            "wasteToday": "Heute Müll", "wasteTomorrow": "Morgen Müll",
            "weekdays": ["Mo", "Di", "Mi", "Do", "Fr", "Sa", "So"],
            "neu": "unbekannt"
          },
          "chores": [
            {"id": "c1", "name": "Staubsaugen", "due": "2026-10-11", "area": "Flur", "assignee": "Sam", "mine": false, "minutes": 15},
            {"id": "c2", "name": "Pflanzen gießen", "due": "2026-10-12", "area": null, "assignee": null, "mine": true, "minutes": 5},
            {"id": "c3", "name": "Fenster putzen", "due": "2026-10-14", "area": null, "assignee": null, "mine": true, "minutes": 30}
          ],
          "laundry": [
            {"id": "l1", "label": "Buntwäsche", "stage": "washing", "endsAt": 2000, "assignee": "Sam", "mine": false},
            {"id": "l2", "label": "Handtücher", "stage": "drying", "endsAt": 500, "assignee": null, "mine": true},
            {"id": "l3", "label": "Fertig", "stage": "done", "endsAt": 100, "assignee": null, "mine": true}
          ],
          "waste": [{"day": "2026-10-13", "name": "Papier", "color": 1}]
        }
        """.trimIndent(),
    )

    private val none: (String, String) -> Boolean = { _, _ -> false }

    @Test
    fun choresDueTodayAndOverdue() {
        val m = WatchContent.build(snapshot, Section.CHORES, today, none)
        assertEquals(listOf("c1", "c2"), m.rows.map { it.id })
        assertEquals("Überfällig · Flur · Sam", m.rows[0].subtitle)
        assertNull(m.rows[1].subtitle)
        assertEquals(2, m.open)
        assertEquals("Morgen Müll: Papier", m.banner)
        assertEquals("Staubsaugen", m.line)
    }

    @Test
    fun checkedChoresDoNotCount() {
        val m = WatchContent.build(snapshot, Section.CHORES, today, checked = { kind, id -> kind == KIND_CHORE && id == "c1" })
        assertTrue(m.rows[0].checked)
        assertEquals(1, m.open)
        assertEquals("Pflanzen gießen", m.line)
    }

    @Test
    fun choresFollowTheWatchDate() {
        // Ohne neuen Stand: zwei Tage später ist auch c3 fällig.
        val m = WatchContent.build(snapshot, Section.CHORES, today.plusDays(2), none)
        assertEquals(listOf("c1", "c2", "c3"), m.rows.map { it.id })
    }

    @Test
    fun laundryShowsWhatIsDueFirst() {
        val m = WatchContent.build(snapshot, Section.LAUNDRY, today, none, now = 1000)
        // Trocken (wegräumen) vor noch laufender Wäsche; Weggeräumtes fehlt.
        assertEquals(listOf("l2", "l1"), m.rows.map { it.id })
        assertEquals("Wegräumen", m.rows[0].subtitle)
        assertTrue(m.rows[1].subtitle!!.startsWith("Wäscht bis "))
        assertTrue(m.rows[1].subtitle!!.endsWith(" · Sam"))
        assertEquals(1, m.open)
        assertEquals("Handtücher · Wegräumen", m.line)
        assertFalse(m.rows.any { it.checked })
    }

    @Test
    fun laundryFinishesWithoutNewSnapshot() {
        val m = WatchContent.build(snapshot, Section.LAUNDRY, today, none, now = 3000)
        assertEquals(listOf("l1", "l2"), m.rows.map { it.id })
        assertEquals("Aufhängen · Sam", m.rows[0].subtitle)
        assertEquals(2, m.open)
    }

    @Test
    fun emptySnapshotIsTolerated() {
        val m = WatchContent.build(JSONObject("{}"), Section.LAUNDRY, today, none)
        assertTrue(m.rows.isEmpty())
        assertEquals(0, m.open)
    }

    @Test
    fun keysCoverCheckableRows() {
        assertEquals(
            setOf("chore|c1", "chore|c2", "chore|c3"),
            WatchContent.keys(snapshot),
        )
    }
}

class OutboxTest {
    private val now = 1_000_000_000L

    @Test
    fun roundTripAndLatestWins() {
        var list = Outbox.put(emptyList(), WatchAction(KIND_CHORE, "s1", true, now))
        list = Outbox.put(list, WatchAction(KIND_CHORE, "c1", true, now + 1))
        list = Outbox.put(list, WatchAction(KIND_CHORE, "s1", false, now + 2))
        val parsed = Outbox.parse(Outbox.encode(list))
        assertEquals(2, parsed.size)
        assertEquals(WatchAction(KIND_CHORE, "s1", false, now + 2), parsed.last())
    }

    @Test
    fun pruneDropsAckedGoneAndExpired() {
        val list = listOf(
            WatchAction(KIND_CHORE, "acked", true, now),
            WatchAction(KIND_CHORE, "newer", true, now + 5),
            WatchAction(KIND_CHORE, "gone", true, now),
            WatchAction(KIND_CHORE, "old", true, now - Outbox.MAX_AGE_MS - 1),
        )
        val acks = Outbox.parseAcks("""{"chore|acked": $now, "chore|newer": $now}""")
        val present = setOf("chore|acked", "chore|newer", "chore|old")
        val left = Outbox.prune(list, acks, present, now + 10)
        assertEquals(listOf("newer"), left.map { it.id })
    }

    @Test
    fun pruneWithoutSnapshotKeepsUnacked() {
        val list = listOf(WatchAction(KIND_CHORE, "c1", true, now))
        assertEquals(list, Outbox.prune(list, emptyMap(), null, now))
    }

    @Test
    fun brokenJsonIsIgnored() {
        assertTrue(Outbox.parse("kaputt").isEmpty())
        assertTrue(Outbox.parse("""[{"kind":"chore"}, 3]""").isEmpty())
        assertTrue(Outbox.parseAcks("[]").isEmpty())
    }
}
