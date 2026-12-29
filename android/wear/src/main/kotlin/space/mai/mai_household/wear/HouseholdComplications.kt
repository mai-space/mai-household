package space.mai.mai_household.wear

import android.app.PendingIntent
import android.content.Intent
import android.graphics.drawable.Icon
import androidx.wear.watchface.complications.data.ComplicationData
import androidx.wear.watchface.complications.data.ComplicationType
import androidx.wear.watchface.complications.data.LongTextComplicationData
import androidx.wear.watchface.complications.data.MonochromaticImage
import androidx.wear.watchface.complications.data.PlainComplicationText
import androidx.wear.watchface.complications.data.ShortTextComplicationData
import androidx.wear.watchface.complications.datasource.ComplicationRequest
import androidx.wear.watchface.complications.datasource.SuspendingComplicationDataSourceService

/** Offene Aufgaben heute (Anzahl bzw. nächste Aufgabe). */
class ChoresComplicationService : HouseholdComplicationService(Section.CHORES)

/** Wäsche: was jetzt zu tun ist (Anzahl bzw. nächster Waschgang). */
class LaundryComplicationService : HouseholdComplicationService(Section.LAUNDRY)

/** Komplikation fürs Zifferblatt; Tippen öffnet die Liste auf der Uhr. */
abstract class HouseholdComplicationService(private val section: Section) :
    SuspendingComplicationDataSourceService() {

    override suspend fun onComplicationRequest(request: ComplicationRequest): ComplicationData? {
        val model = WatchStore.model(this, section)
        if (model == null) PhoneLink.refresh(this)
        return data(request.complicationType, texts(model), tap())
    }

    override fun getPreviewData(type: ComplicationType): ComplicationData? {
        val preview = when (section) {
            Section.CHORES -> Texts("2", getString(R.string.short_chores), getString(R.string.tile_chores))
            Section.LAUNDRY -> Texts("1", getString(R.string.short_laundry), getString(R.string.tile_laundry))
        }
        return data(type, preview, null)
    }

    /** Kurz (Zahl/Wort), Titel und lange Zeile. */
    private class Texts(val short: String, val title: String, val long: String)

    private fun texts(model: SectionModel?): Texts {
        val shortTitle = getString(
            when (section) {
                Section.CHORES -> R.string.short_chores
                Section.LAUNDRY -> R.string.short_laundry
            },
        )
        if (model == null) return Texts("–", shortTitle, getString(R.string.setup))
        return Texts(model.open.toString(), shortTitle, model.line)
    }

    private fun data(type: ComplicationType, texts: Texts, tap: PendingIntent?): ComplicationData? {
        val description = plain(texts.title + ": " + texts.long)
        val icon = MonochromaticImage.Builder(Icon.createWithResource(this, iconRes())).build()
        return when (type) {
            ComplicationType.SHORT_TEXT ->
                ShortTextComplicationData.Builder(plain(texts.short), description)
                    .setTitle(plain(texts.title))
                    .setMonochromaticImage(icon)
                    .setTapAction(tap)
                    .build()
            ComplicationType.LONG_TEXT ->
                LongTextComplicationData.Builder(plain(texts.long), description)
                    .setTitle(plain(texts.title))
                    .setMonochromaticImage(icon)
                    .setTapAction(tap)
                    .build()
            else -> null
        }
    }

    private fun iconRes() = when (section) {
        Section.CHORES -> R.drawable.ic_chores
        Section.LAUNDRY -> R.drawable.ic_laundry
    }

    private fun plain(text: String) = PlainComplicationText.Builder(text).build()

    private fun tap(): PendingIntent {
        val intent = Intent(this, WatchActivity::class.java)
            .putExtra(WatchActivity.EXTRA_SECTION, section.name)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
        return PendingIntent.getActivity(
            this,
            section.ordinal,
            intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }
}
