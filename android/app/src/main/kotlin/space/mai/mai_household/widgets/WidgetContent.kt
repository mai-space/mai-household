package space.mai.mai_household.widgets

import android.content.Context
import android.content.Intent
import android.net.Uri
import org.json.JSONArray
import org.json.JSONObject
import space.mai.mai_household.R
import java.time.Instant
import java.time.LocalDate
import java.time.ZoneId
import java.time.format.DateTimeFormatter
import java.time.format.FormatStyle

/** Die Homescreen-Widgets. */
enum class WidgetKind(val icon: Int, val label: Int, val openLink: String) {
    CHORES(R.drawable.ic_widget_chores, R.string.widget_chores_label, WidgetLinks.CHORES),
    LAUNDRY(R.drawable.ic_widget_laundry, R.string.widget_laundry_label, WidgetLinks.LAUNDRY),
}

/** Ziele in der App (ausgewertet in `lib/home_widgets/home_widgets.dart`). */
object WidgetLinks {
    const val SCHEME = "maihh-widget"
    const val CHORES = "$SCHEME://open/chores"
    const val LAUNDRY = "$SCHEME://open/laundry"
    const val WASTE = "$SCHEME://open/waste"
}

/** Eine Listenzeile. [toggleId] gesetzt = abhakbar, sonst [link] öffnen. */
data class WidgetRow(
    val key: String,
    val title: String,
    val subtitle: String?,
    val meta: String?,
    val checked: Boolean,
    val toggleId: String?,
    val link: String?,
    val showChevron: Boolean = false,
) {
    val stableId: Long get() = key.hashCode().toLong()

    fun fillIn(kind: WidgetKind): Intent = Intent().apply {
        if (toggleId != null) {
            putExtra(HouseholdWidgets.EXTRA_KIND, kind.name)
            putExtra(HouseholdWidgets.EXTRA_ID, toggleId)
        } else if (link != null) {
            data = Uri.parse(link)
        }
    }
}

/** Was ein Widget gerade zeigt — unabhängig von der Größe. */
data class WidgetModel(
    val title: String,
    val count: Int?,
    val banner: String?,
    val rows: List<WidgetRow>,
    val empty: String,
    /** Kurzform für die kleine Größe. */
    val line: String,
    /** Erste offene Zeile (Häkchen in der kleinen Größe). */
    val firstOpen: WidgetRow?,
    /** Ziel beim Tippen auf die kleine Größe. */
    val stripLink: String,
    /** Überschrift der kleinen Größe. */
    val stripTitle: String = title,
)

/**
 * Baut aus dem App-Stand den Inhalt. „Heute“ bestimmt das Gerät beim
 * Zeichnen, damit nach Mitternacht das Richtige erscheint, auch wenn die App
 * nicht lief.
 */
object WidgetContent {
    fun build(context: Context, kind: WidgetKind, today: LocalDate = LocalDate.now()): WidgetModel {
        val snapshot = WidgetStore.snapshot(context)
            ?: return setup(context, kind)
        val labels = snapshot.optJSONObject("labels") ?: JSONObject()
        return when (kind) {
            WidgetKind.CHORES -> chores(context, snapshot, labels, today)
            WidgetKind.LAUNDRY -> laundry(snapshot, labels, System.currentTimeMillis())
        }
    }

    private fun setup(context: Context, kind: WidgetKind): WidgetModel {
        val text = context.getString(R.string.widget_setup)
        return WidgetModel(
            title = context.getString(kind.label),
            count = null,
            banner = null,
            rows = emptyList(),
            empty = text,
            line = text,
            firstOpen = null,
            stripLink = kind.openLink,
        )
    }

    private fun chores(
        context: Context,
        snapshot: JSONObject,
        labels: JSONObject,
        today: LocalDate,
    ): WidgetModel {
        val todayKey = today.toString()
        val checked = WidgetStore.pendingIds(context, WidgetStore.KIND_CHORE)
        val rows = ArrayList<WidgetRow>()
        for (c in objects(snapshot.optJSONArray("chores"))) {
            val id = c.optString("id")
            val due = c.optString("due")
            if (id.isEmpty() || due > todayKey) continue
            val overdue = due < todayKey
            val subtitle = listOfNotNull(
                if (overdue) labels.optString("overdue") else null,
                c.text("area"),
                if (c.optBoolean("mine")) null else c.text("assignee"),
            ).filter { it.isNotEmpty() }.joinToString(" · ")
            rows.add(
                WidgetRow(
                    key = "chore:$id",
                    title = c.optString("name"),
                    subtitle = subtitle.ifEmpty { null },
                    meta = c.optInt("minutes").takeIf { it > 0 }?.let { "$it min" },
                    checked = id in checked,
                    toggleId = id,
                    link = null,
                ),
            )
        }
        val banner = waste(snapshot, labels, today)
        val open = rows.count { !it.checked }
        val firstOpen = rows.firstOrNull { !it.checked }
        val title = labels.optString("chores")
        return WidgetModel(
            title = title,
            count = open.takeIf { it > 0 },
            banner = banner,
            rows = rows,
            empty = labels.optString("choresEmpty"),
            line = firstOpen?.title ?: banner ?: labels.optString("choresEmpty"),
            firstOpen = firstOpen,
            stripLink = WidgetLinks.CHORES,
        )
    }

    /** „Heute wird abgeholt: Papier“ bzw. für morgen. */
    private fun waste(snapshot: JSONObject, labels: JSONObject, today: LocalDate): String? {
        val all = objects(snapshot.optJSONArray("waste"))
        fun on(day: LocalDate) = all.filter { it.optString("day") == day.toString() }
            .map { it.optString("name") }
            .distinct()
        val now = on(today)
        if (now.isNotEmpty()) return labels.optString("wasteToday") + ": " + now.joinToString(", ")
        val next = on(today.plusDays(1))
        if (next.isNotEmpty()) return labels.optString("wasteTomorrow") + ": " + next.joinToString(", ")
        return null
    }

    /**
     * Laufende Waschgänge. Der Zustand ergibt sich wie in der App aus Stufe
     * und `endsAt` (`lib/domain/laundry/laundry.dart`), damit „fertig“ auch
     * ohne laufende App stimmt.
     */
    private fun laundry(snapshot: JSONObject, labels: JSONObject, now: Long): WidgetModel {
        val time = DateTimeFormatter.ofLocalizedTime(FormatStyle.SHORT)
        val rows = ArrayList<Pair<Int, WidgetRow>>()
        for (l in objects(snapshot.optJSONArray("laundry"))) {
            val id = l.optString("id")
            val stage = l.optString("stage")
            if (id.isEmpty() || stage == "done") continue
            val endsAt = l.optLong("endsAt")
            val over = now >= endsAt
            val until = Instant.ofEpochMilli(endsAt).atZone(ZoneId.systemDefault()).format(time)
            // Rang wie in der App: erst was jetzt zu tun ist, dann Laufendes.
            val (rank, meta) = when {
                stage == "washing" && over -> 0 to labels.optString("laundryReadyToHang")
                stage == "washing" -> 2 to labels.optString("laundryWashingUntil").replace("%s", until)
                over -> 1 to labels.optString("laundryReadyToPutAway")
                else -> 3 to labels.optString("laundryDryingUntil").replace("%s", until)
            }
            val who = if (l.optBoolean("mine")) null else l.text("assignee")
            rows.add(
                rank to WidgetRow(
                    key = "laundry:$id",
                    title = l.optString("label"),
                    subtitle = who,
                    meta = meta,
                    checked = false,
                    toggleId = null,
                    link = WidgetLinks.LAUNDRY,
                ),
            )
        }
        val sorted = rows.sortedBy { it.first }.map { it.second }
        val due = rows.count { it.first <= 1 }
        val first = sorted.firstOrNull()
        return WidgetModel(
            title = labels.optString("laundry"),
            count = due.takeIf { it > 0 },
            banner = null,
            rows = sorted,
            empty = labels.optString("laundryEmpty"),
            line = first?.let { it.title + " · " + it.meta } ?: labels.optString("laundryEmpty"),
            firstOpen = null,
            stripLink = WidgetLinks.LAUNDRY,
        )
    }

    private fun objects(array: JSONArray?): List<JSONObject> {
        if (array == null) return emptyList()
        val out = ArrayList<JSONObject>(array.length())
        for (i in 0 until array.length()) array.optJSONObject(i)?.let { out.add(it) }
        return out
    }

    /** Text oder `null` (JSON-null, fehlend, leer). */
    private fun JSONObject.text(key: String): String? =
        if (isNull(key)) null else optString(key).takeIf { it.isNotEmpty() }
}
