import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @backupTitle.
  ///
  /// In de, this message translates to:
  /// **'Sicherung'**
  String get backupTitle;

  /// No description provided for @backupIntro.
  ///
  /// In de, this message translates to:
  /// **'Alle Listen, Aufgaben, Rezepte und Einstellungen verschlüsselt in einer Datei — für ein neues Handy oder zur Vorsorge. Ohne Passwort ist sie nicht lesbar.'**
  String get backupIntro;

  /// No description provided for @backupCreate.
  ///
  /// In de, this message translates to:
  /// **'Sichern'**
  String get backupCreate;

  /// No description provided for @backupRestore.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellen'**
  String get backupRestore;

  /// No description provided for @backupCreated.
  ///
  /// In de, this message translates to:
  /// **'Sicherung erstellt'**
  String get backupCreated;

  /// No description provided for @backupFailed.
  ///
  /// In de, this message translates to:
  /// **'Das hat leider nicht geklappt.'**
  String get backupFailed;

  /// No description provided for @backupPassphrase.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get backupPassphrase;

  /// No description provided for @backupPassphraseCreateHint.
  ///
  /// In de, this message translates to:
  /// **'Wähle ein Passwort für die Sicherung. Ohne dieses Passwort lässt sie sich nicht wiederherstellen — gut merken!'**
  String get backupPassphraseCreateHint;

  /// No description provided for @backupPassphraseRestoreHint.
  ///
  /// In de, this message translates to:
  /// **'Passwort der Sicherung'**
  String get backupPassphraseRestoreHint;

  /// No description provided for @backupPassphraseRepeat.
  ///
  /// In de, this message translates to:
  /// **'Passwort wiederholen'**
  String get backupPassphraseRepeat;

  /// No description provided for @backupPassphraseMismatch.
  ///
  /// In de, this message translates to:
  /// **'Die Passwörter stimmen nicht überein'**
  String get backupPassphraseMismatch;

  /// No description provided for @backupPassphraseTooShort.
  ///
  /// In de, this message translates to:
  /// **'Mindestens 8 Zeichen'**
  String get backupPassphraseTooShort;

  /// No description provided for @backupPick.
  ///
  /// In de, this message translates to:
  /// **'Sicherung auswählen'**
  String get backupPick;

  /// No description provided for @backupReplace.
  ///
  /// In de, this message translates to:
  /// **'Ersetzen'**
  String get backupReplace;

  /// No description provided for @backupRestoreConfirmTitle.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten ersetzen?'**
  String get backupRestoreConfirmTitle;

  /// No description provided for @backupRestoreConfirmText.
  ///
  /// In de, this message translates to:
  /// **'Einkaufsliste, Aufgaben, Rezepte und Einstellungen auf diesem Gerät werden durch die Sicherung ersetzt. Teilt ihr den Haushalt, gleichen sich die Geräte danach wieder ab — neuere Änderungen der anderen bleiben erhalten.'**
  String get backupRestoreConfirmText;

  /// No description provided for @backupRestored.
  ///
  /// In de, this message translates to:
  /// **'Sicherung vom {date} wiederhergestellt'**
  String backupRestored(String date);

  /// No description provided for @backupShareSubject.
  ///
  /// In de, this message translates to:
  /// **'Haushalt-Sicherung'**
  String get backupShareSubject;

  /// No description provided for @backupTooNew.
  ///
  /// In de, this message translates to:
  /// **'Diese Sicherung stammt aus einer neueren App-Version. Bitte aktualisiere die App.'**
  String get backupTooNew;

  /// No description provided for @backupUnsupported.
  ///
  /// In de, this message translates to:
  /// **'Sicherungen sind hier nicht verfügbar.'**
  String get backupUnsupported;

  /// No description provided for @backupWrongApp.
  ///
  /// In de, this message translates to:
  /// **'Das ist keine Sicherung der Haushalt-App.'**
  String get backupWrongApp;

  /// No description provided for @backupContinue.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get backupContinue;

  /// No description provided for @onboardingRestore.
  ///
  /// In de, this message translates to:
  /// **'Ich habe eine Sicherung'**
  String get onboardingRestore;

  /// No description provided for @backupTooOld.
  ///
  /// In de, this message translates to:
  /// **'Diese Sicherung stammt aus der Vorabversion (mit Küche und Einkauf) und lässt sich nicht mehr übernehmen.'**
  String get backupTooOld;

  /// No description provided for @areaGeneral.
  ///
  /// In de, this message translates to:
  /// **'Ganze Wohnung'**
  String get areaGeneral;

  /// No description provided for @areaKitchen.
  ///
  /// In de, this message translates to:
  /// **'Küche'**
  String get areaKitchen;

  /// No description provided for @areaBath.
  ///
  /// In de, this message translates to:
  /// **'Bad'**
  String get areaBath;

  /// No description provided for @areaLiving.
  ///
  /// In de, this message translates to:
  /// **'Wohnzimmer'**
  String get areaLiving;

  /// No description provided for @areaBedroom.
  ///
  /// In de, this message translates to:
  /// **'Schlafzimmer'**
  String get areaBedroom;

  /// No description provided for @areaLaundry.
  ///
  /// In de, this message translates to:
  /// **'Wäsche'**
  String get areaLaundry;

  /// No description provided for @areaOutside.
  ///
  /// In de, this message translates to:
  /// **'Draußen'**
  String get areaOutside;

  /// No description provided for @tplVacuum.
  ///
  /// In de, this message translates to:
  /// **'Staubsaugen'**
  String get tplVacuum;

  /// No description provided for @tplMop.
  ///
  /// In de, this message translates to:
  /// **'Boden wischen'**
  String get tplMop;

  /// No description provided for @tplDust.
  ///
  /// In de, this message translates to:
  /// **'Staub wischen'**
  String get tplDust;

  /// No description provided for @tplTrash.
  ///
  /// In de, this message translates to:
  /// **'Mülleimer leeren'**
  String get tplTrash;

  /// No description provided for @tplDishwasher.
  ///
  /// In de, this message translates to:
  /// **'Spülmaschine ausräumen'**
  String get tplDishwasher;

  /// No description provided for @tplFridge.
  ///
  /// In de, this message translates to:
  /// **'Kühlschrank auswischen'**
  String get tplFridge;

  /// No description provided for @tplStove.
  ///
  /// In de, this message translates to:
  /// **'Herd & Ofen reinigen'**
  String get tplStove;

  /// No description provided for @tplBathroom.
  ///
  /// In de, this message translates to:
  /// **'Bad putzen'**
  String get tplBathroom;

  /// No description provided for @tplTowels.
  ///
  /// In de, this message translates to:
  /// **'Handtücher wechseln'**
  String get tplTowels;

  /// No description provided for @tplDrain.
  ///
  /// In de, this message translates to:
  /// **'Abfluss reinigen'**
  String get tplDrain;

  /// No description provided for @tplBedding.
  ///
  /// In de, this message translates to:
  /// **'Bettwäsche wechseln'**
  String get tplBedding;

  /// No description provided for @tplLaundry.
  ///
  /// In de, this message translates to:
  /// **'Wäsche waschen'**
  String get tplLaundry;

  /// No description provided for @tplPlants.
  ///
  /// In de, this message translates to:
  /// **'Pflanzen gießen'**
  String get tplPlants;

  /// No description provided for @tplGlass.
  ///
  /// In de, this message translates to:
  /// **'Altglas wegbringen'**
  String get tplGlass;

  /// No description provided for @tplWindows.
  ///
  /// In de, this message translates to:
  /// **'Fenster putzen'**
  String get tplWindows;

  /// No description provided for @wasteResidual.
  ///
  /// In de, this message translates to:
  /// **'Restmüll'**
  String get wasteResidual;

  /// No description provided for @wasteOrganic.
  ///
  /// In de, this message translates to:
  /// **'Bio'**
  String get wasteOrganic;

  /// No description provided for @wastePaper.
  ///
  /// In de, this message translates to:
  /// **'Papier'**
  String get wastePaper;

  /// No description provided for @wastePackaging.
  ///
  /// In de, this message translates to:
  /// **'Gelber Sack'**
  String get wastePackaging;

  /// No description provided for @wasteGlass.
  ///
  /// In de, this message translates to:
  /// **'Glas'**
  String get wasteGlass;

  /// No description provided for @wasteOther.
  ///
  /// In de, this message translates to:
  /// **'Sonstiges'**
  String get wasteOther;

  /// No description provided for @tplIroning.
  ///
  /// In de, this message translates to:
  /// **'Bügeln'**
  String get tplIroning;

  /// No description provided for @tplLaundryFold.
  ///
  /// In de, this message translates to:
  /// **'Wäsche zusammenlegen'**
  String get tplLaundryFold;

  /// No description provided for @choreAdd.
  ///
  /// In de, this message translates to:
  /// **'Aufgabe'**
  String get choreAdd;

  /// No description provided for @choreEdit.
  ///
  /// In de, this message translates to:
  /// **'Aufgabe bearbeiten'**
  String get choreEdit;

  /// No description provided for @choreAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get choreAll;

  /// No description provided for @choreMine.
  ///
  /// In de, this message translates to:
  /// **'Meine'**
  String get choreMine;

  /// No description provided for @choreAnyone.
  ///
  /// In de, this message translates to:
  /// **'Wer Zeit hat'**
  String get choreAnyone;

  /// No description provided for @choreArea.
  ///
  /// In de, this message translates to:
  /// **'Bereich'**
  String get choreArea;

  /// No description provided for @choreCompleted.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ erledigt — danke!'**
  String choreCompleted(String name);

  /// No description provided for @choreDeleted.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ gelöscht'**
  String choreDeleted(String name);

  /// No description provided for @choreDone.
  ///
  /// In de, this message translates to:
  /// **'Erledigt'**
  String get choreDone;

  /// No description provided for @choreDoneBy.
  ///
  /// In de, this message translates to:
  /// **'{name} hat’s gemacht'**
  String choreDoneBy(String name);

  /// No description provided for @choreDoneByMe.
  ///
  /// In de, this message translates to:
  /// **'Hab ich gemacht'**
  String get choreDoneByMe;

  /// No description provided for @choreDoneTodayAlready.
  ///
  /// In de, this message translates to:
  /// **'Heute schon erledigt'**
  String get choreDoneTodayAlready;

  /// No description provided for @choreDueIn.
  ///
  /// In de, this message translates to:
  /// **'in {count} Tagen'**
  String choreDueIn(int count);

  /// No description provided for @choreDueSince.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{seit gestern dran} other{seit {count} Tagen dran}}'**
  String choreDueSince(int count);

  /// No description provided for @choreDueToday.
  ///
  /// In de, this message translates to:
  /// **'heute dran'**
  String get choreDueToday;

  /// No description provided for @choreDueTomorrow.
  ///
  /// In de, this message translates to:
  /// **'morgen'**
  String get choreDueTomorrow;

  /// No description provided for @choreEffort.
  ///
  /// In de, this message translates to:
  /// **'Aufwand'**
  String get choreEffort;

  /// No description provided for @choreEffortMinutes.
  ///
  /// In de, this message translates to:
  /// **'~{count} min'**
  String choreEffortMinutes(int count);

  /// No description provided for @choreEmptyTitle.
  ///
  /// In de, this message translates to:
  /// **'Nichts zu tun'**
  String get choreEmptyTitle;

  /// No description provided for @choreEmptyMessage.
  ///
  /// In de, this message translates to:
  /// **'Lege Aufgaben an — z. B. Staubsaugen alle 7 Tage. Die App zeigt dann, wann es wieder dran ist.'**
  String get choreEmptyMessage;

  /// No description provided for @choreEveryDays.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{täglich} other{alle {count} Tage}}'**
  String choreEveryDays(int count);

  /// No description provided for @choreFloatingHint.
  ///
  /// In de, this message translates to:
  /// **'Gezählt ab der letzten Erledigung — wer später putzt, verschiebt den nächsten Termin.'**
  String get choreFloatingHint;

  /// No description provided for @choreHistory.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt erledigt'**
  String get choreHistory;

  /// No description provided for @choreName.
  ///
  /// In de, this message translates to:
  /// **'Was ist zu tun?'**
  String get choreName;

  /// No description provided for @choreNameHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Bad putzen'**
  String get choreNameHint;

  /// No description provided for @choreNoDate.
  ///
  /// In de, this message translates to:
  /// **'Ohne Datum'**
  String get choreNoDate;

  /// No description provided for @choreRemind.
  ///
  /// In de, this message translates to:
  /// **'In der Tageszusammenfassung'**
  String get choreRemind;

  /// No description provided for @choreRemindHint.
  ///
  /// In de, this message translates to:
  /// **'Eine gebündelte Erinnerung pro Tag — kein Dauer-Ping.'**
  String get choreRemindHint;

  /// No description provided for @choreRepeat.
  ///
  /// In de, this message translates to:
  /// **'Wiederholung'**
  String get choreRepeat;

  /// No description provided for @choreRepeatFloating.
  ///
  /// In de, this message translates to:
  /// **'Regelmäßig'**
  String get choreRepeatFloating;

  /// No description provided for @choreRepeatWeekly.
  ///
  /// In de, this message translates to:
  /// **'Wochentage'**
  String get choreRepeatWeekly;

  /// No description provided for @choreRepeatOnce.
  ///
  /// In de, this message translates to:
  /// **'Einmalig'**
  String get choreRepeatOnce;

  /// No description provided for @choreRotating.
  ///
  /// In de, this message translates to:
  /// **'Reihum'**
  String get choreRotating;

  /// No description provided for @choreRotatingHint.
  ///
  /// In de, this message translates to:
  /// **'Nach jedem Erledigen ist die nächste Person dran (pausierte werden übersprungen).'**
  String get choreRotatingHint;

  /// No description provided for @choreSectionDue.
  ///
  /// In de, this message translates to:
  /// **'Jetzt dran'**
  String get choreSectionDue;

  /// No description provided for @choreSectionSoon.
  ///
  /// In de, this message translates to:
  /// **'Diese Woche'**
  String get choreSectionSoon;

  /// No description provided for @choreSectionLater.
  ///
  /// In de, this message translates to:
  /// **'Später'**
  String get choreSectionLater;

  /// No description provided for @choreSnooze.
  ///
  /// In de, this message translates to:
  /// **'Heute nicht'**
  String get choreSnooze;

  /// No description provided for @choreWho.
  ///
  /// In de, this message translates to:
  /// **'Wer?'**
  String get choreWho;

  /// No description provided for @fairnessTitle.
  ///
  /// In de, this message translates to:
  /// **'Wer hat was gemacht'**
  String get fairnessTitle;

  /// No description provided for @fairnessWeek.
  ///
  /// In de, this message translates to:
  /// **'7 Tage'**
  String get fairnessWeek;

  /// No description provided for @fairnessMonth.
  ///
  /// In de, this message translates to:
  /// **'30 Tage'**
  String get fairnessMonth;

  /// No description provided for @fairnessIntro.
  ///
  /// In de, this message translates to:
  /// **'Aufwand in Minuten — zum Ausgleichen, nicht zum Vergleichen.'**
  String get fairnessIntro;

  /// No description provided for @fairnessEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch nichts erledigt in diesem Zeitraum.'**
  String get fairnessEmpty;

  /// No description provided for @fairnessMinutes.
  ///
  /// In de, this message translates to:
  /// **'{count} min'**
  String fairnessMinutes(int count);

  /// No description provided for @fairnessRecent.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt'**
  String get fairnessRecent;

  /// No description provided for @wasteTitle.
  ///
  /// In de, this message translates to:
  /// **'Müllabfuhr'**
  String get wasteTitle;

  /// No description provided for @wasteAdd.
  ///
  /// In de, this message translates to:
  /// **'Termine hinzufügen'**
  String get wasteAdd;

  /// No description provided for @wasteImport.
  ///
  /// In de, this message translates to:
  /// **'Abfallkalender importieren (.ics)'**
  String get wasteImport;

  /// No description provided for @wasteImported.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Keine neuen Termine} =1{1 Termin hinzugefügt} other{{count} Termine hinzugefügt}}'**
  String wasteImported(int count);

  /// No description provided for @wasteEmptyTitle.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Abfuhrtermine'**
  String get wasteEmptyTitle;

  /// No description provided for @wasteEmptyMessage.
  ///
  /// In de, this message translates to:
  /// **'Lade den Abfallkalender deiner Stadt als .ics herunter und importiere ihn — oder trage den Rhythmus selbst ein. Erinnerung kommt am Vorabend.'**
  String get wasteEmptyMessage;

  /// No description provided for @wasteFirstDate.
  ///
  /// In de, this message translates to:
  /// **'Nächste Abholung'**
  String get wasteFirstDate;

  /// No description provided for @wasteRepeat.
  ///
  /// In de, this message translates to:
  /// **'Rhythmus'**
  String get wasteRepeat;

  /// No description provided for @wasteOnce.
  ///
  /// In de, this message translates to:
  /// **'Einmalig'**
  String get wasteOnce;

  /// No description provided for @wasteWeekly.
  ///
  /// In de, this message translates to:
  /// **'Wöchentlich'**
  String get wasteWeekly;

  /// No description provided for @wasteBiweekly.
  ///
  /// In de, this message translates to:
  /// **'Alle 2 Wochen'**
  String get wasteBiweekly;

  /// No description provided for @wasteFourWeekly.
  ///
  /// In de, this message translates to:
  /// **'Alle 4 Wochen'**
  String get wasteFourWeekly;

  /// No description provided for @wasteToday.
  ///
  /// In de, this message translates to:
  /// **'Heute wird abgeholt'**
  String get wasteToday;

  /// No description provided for @wasteTomorrow.
  ///
  /// In de, this message translates to:
  /// **'Morgen früh rausstellen'**
  String get wasteTomorrow;

  /// No description provided for @wasteNobody.
  ///
  /// In de, this message translates to:
  /// **'Wer Zeit hat'**
  String get wasteNobody;

  /// No description provided for @wasteAssign.
  ///
  /// In de, this message translates to:
  /// **'{name} stellt raus'**
  String wasteAssign(String name);

  /// No description provided for @wasteDeleteFuture.
  ///
  /// In de, this message translates to:
  /// **'Alle künftigen Termine löschen'**
  String get wasteDeleteFuture;

  /// No description provided for @fairSplit.
  ///
  /// In de, this message translates to:
  /// **'Fair verteilen'**
  String get fairSplit;

  /// No description provided for @fairSplitAi.
  ///
  /// In de, this message translates to:
  /// **'Mit KI vorschlagen'**
  String get fairSplitAi;

  /// No description provided for @fairSplitNothing.
  ///
  /// In de, this message translates to:
  /// **'Keine wiederkehrenden Aufgaben zum Verteilen.'**
  String get fairSplitNothing;

  /// No description provided for @fairSplitApplied.
  ///
  /// In de, this message translates to:
  /// **'Zuständigkeiten übernommen'**
  String get fairSplitApplied;

  /// No description provided for @fairSplitApply.
  ///
  /// In de, this message translates to:
  /// **'Übernehmen'**
  String get fairSplitApply;

  /// No description provided for @appTitle.
  ///
  /// In de, this message translates to:
  /// **'Haushalt'**
  String get appTitle;

  /// No description provided for @commonAdd.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get commonAdd;

  /// No description provided for @commonCancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get commonCancel;

  /// No description provided for @commonDelete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get commonDelete;

  /// No description provided for @commonEdit.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get commonEdit;

  /// No description provided for @commonNext.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get commonNext;

  /// No description provided for @commonRename.
  ///
  /// In de, this message translates to:
  /// **'Umbenennen'**
  String get commonRename;

  /// No description provided for @commonSave.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get commonSave;

  /// No description provided for @commonUndo.
  ///
  /// In de, this message translates to:
  /// **'Rückgängig'**
  String get commonUndo;

  /// No description provided for @tabToday.
  ///
  /// In de, this message translates to:
  /// **'Heute'**
  String get tabToday;

  /// No description provided for @tabChores.
  ///
  /// In de, this message translates to:
  /// **'Aufgaben'**
  String get tabChores;

  /// No description provided for @commonRetry.
  ///
  /// In de, this message translates to:
  /// **'Erneut versuchen'**
  String get commonRetry;

  /// No description provided for @commonUnderstood.
  ///
  /// In de, this message translates to:
  /// **'Verstanden'**
  String get commonUnderstood;

  /// No description provided for @keyUnavailableTitle.
  ///
  /// In de, this message translates to:
  /// **'Daten gerade nicht lesbar'**
  String get keyUnavailableTitle;

  /// No description provided for @keyUnavailableText.
  ///
  /// In de, this message translates to:
  /// **'Der Schlüssel deiner verschlüsselten Daten ist gerade nicht erreichbar. Deine Daten sind sicher — versuch es gleich noch einmal oder starte das Gerät neu.'**
  String get keyUnavailableText;

  /// No description provided for @unreadableTitle.
  ///
  /// In de, this message translates to:
  /// **'Alte Daten nicht lesbar'**
  String get unreadableTitle;

  /// No description provided for @unreadableText.
  ///
  /// In de, this message translates to:
  /// **'Deine bisherigen Daten ließen sich auf diesem Gerät nicht mehr entschlüsseln und wurden beiseitegelegt. Teilst du den Haushalt mit anderen Geräten, kommen die gemeinsamen Listen beim nächsten Abgleich zurück.'**
  String get unreadableText;

  /// No description provided for @tabLaundry.
  ///
  /// In de, this message translates to:
  /// **'Wäsche'**
  String get tabLaundry;

  /// No description provided for @tabWaste.
  ///
  /// In de, this message translates to:
  /// **'Müll'**
  String get tabWaste;

  /// No description provided for @householdTitle.
  ///
  /// In de, this message translates to:
  /// **'Familie & Einstellungen'**
  String get householdTitle;

  /// No description provided for @householdPeople.
  ///
  /// In de, this message translates to:
  /// **'Personen'**
  String get householdPeople;

  /// No description provided for @memberMe.
  ///
  /// In de, this message translates to:
  /// **'{name} (ich)'**
  String memberMe(String name);

  /// No description provided for @memberAdd.
  ///
  /// In de, this message translates to:
  /// **'Person hinzufügen'**
  String get memberAdd;

  /// No description provided for @memberAddHint.
  ///
  /// In de, this message translates to:
  /// **'Auch ohne eigenes Handy, z. B. Kinder'**
  String get memberAddHint;

  /// No description provided for @memberPaused.
  ///
  /// In de, this message translates to:
  /// **'Pausiert (z. B. Urlaub)'**
  String get memberPaused;

  /// No description provided for @memberPausedHint.
  ///
  /// In de, this message translates to:
  /// **'Wird bei „Reihum“ übersprungen'**
  String get memberPausedHint;

  /// No description provided for @memberRemove.
  ///
  /// In de, this message translates to:
  /// **'Aus dem Haushalt entfernen'**
  String get memberRemove;

  /// No description provided for @householdSharing.
  ///
  /// In de, this message translates to:
  /// **'Ohne Server: im WLAN teilen'**
  String get householdSharing;

  /// No description provided for @householdSharingIntro.
  ///
  /// In de, this message translates to:
  /// **'Ohne Konto und ohne Server: Geräte im selben WLAN gleichen sich direkt und verschlüsselt ab, solange die App offen ist.'**
  String get householdSharingIntro;

  /// No description provided for @householdLeave.
  ///
  /// In de, this message translates to:
  /// **'Haushalt verlassen'**
  String get householdLeave;

  /// No description provided for @householdLeaveHint.
  ///
  /// In de, this message translates to:
  /// **'Daten bleiben auf diesem Gerät, Teilen endet'**
  String get householdLeaveHint;

  /// No description provided for @householdLeaveConfirm.
  ///
  /// In de, this message translates to:
  /// **'Dieses Gerät gleicht danach nicht mehr mit den anderen ab. Die Einträge bleiben hier als eigene Kopie erhalten.'**
  String get householdLeaveConfirm;

  /// No description provided for @householdReminders.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen'**
  String get householdReminders;

  /// No description provided for @remindersEnabled.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen'**
  String get remindersEnabled;

  /// No description provided for @remindersHint.
  ///
  /// In de, this message translates to:
  /// **'Eine Tageszusammenfassung und Müll am Vorabend — sonst nichts.'**
  String get remindersHint;

  /// No description provided for @remindersDenied.
  ///
  /// In de, this message translates to:
  /// **'Benachrichtigungen sind in den Systemeinstellungen ausgeschaltet.'**
  String get remindersDenied;

  /// No description provided for @remindersSummary.
  ///
  /// In de, this message translates to:
  /// **'Tageszusammenfassung'**
  String get remindersSummary;

  /// No description provided for @remindersWaste.
  ///
  /// In de, this message translates to:
  /// **'Müll-Erinnerung (Vorabend)'**
  String get remindersWaste;

  /// No description provided for @householdAbout.
  ///
  /// In de, this message translates to:
  /// **'Über die App'**
  String get householdAbout;

  /// No description provided for @householdPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten bleiben auf euren Geräten. Kein Konto nötig, keine Werbung, keine Analyse. Geteilt wird nur, wenn ihr es einschaltet: direkt im WLAN oder Ende-zu-Ende-verschlüsselt über euren eigenen Familienserver.'**
  String get householdPrivacy;

  /// No description provided for @shareInviteTitle.
  ///
  /// In de, this message translates to:
  /// **'Gerät hinzufügen'**
  String get shareInviteTitle;

  /// No description provided for @shareInviteSubtitle.
  ///
  /// In de, this message translates to:
  /// **'QR-Code zeigen'**
  String get shareInviteSubtitle;

  /// No description provided for @shareInviteIntro.
  ///
  /// In de, this message translates to:
  /// **'Öffne die App auf dem anderen Handy, wähle „QR-Code scannen“ und halte es hierauf. Beide Geräte müssen im selben WLAN sein.'**
  String get shareInviteIntro;

  /// No description provided for @shareNoWifi.
  ///
  /// In de, this message translates to:
  /// **'Kein WLAN gefunden. Verbinde beide Geräte mit demselben WLAN.'**
  String get shareNoWifi;

  /// No description provided for @shareWaiting.
  ///
  /// In de, this message translates to:
  /// **'Warte auf das andere Gerät …'**
  String get shareWaiting;

  /// No description provided for @shareJoined.
  ///
  /// In de, this message translates to:
  /// **'{name} ist dabei!'**
  String shareJoined(String name);

  /// No description provided for @shareSameWifi.
  ///
  /// In de, this message translates to:
  /// **'Gleiches WLAN, App auf beiden Geräten offen'**
  String get shareSameWifi;

  /// No description provided for @shareSecurityNote.
  ///
  /// In de, this message translates to:
  /// **'Der Code enthält den Schlüssel eures Haushalts. Zeige ihn nur Menschen, die dazugehören.'**
  String get shareSecurityNote;

  /// No description provided for @scanTitle.
  ///
  /// In de, this message translates to:
  /// **'QR-Code scannen'**
  String get scanTitle;

  /// No description provided for @scanSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Einem Haushalt beitreten oder direkt abgleichen'**
  String get scanSubtitle;

  /// No description provided for @scanHint.
  ///
  /// In de, this message translates to:
  /// **'Auf dem anderen Gerät: Haushalt → Gerät hinzufügen'**
  String get scanHint;

  /// No description provided for @joinTitle.
  ///
  /// In de, this message translates to:
  /// **'Haushalt von {name} beitreten'**
  String joinTitle(String name);

  /// No description provided for @joinKeepQuestion.
  ///
  /// In de, this message translates to:
  /// **'Auf diesem Gerät gibt es schon Einträge. Sollen sie in den gemeinsamen Haushalt übernommen werden?'**
  String get joinKeepQuestion;

  /// No description provided for @joinKeepMine.
  ///
  /// In de, this message translates to:
  /// **'Übernehmen'**
  String get joinKeepMine;

  /// No description provided for @joinDiscardMine.
  ///
  /// In de, this message translates to:
  /// **'Verwerfen'**
  String get joinDiscardMine;

  /// No description provided for @joinConnecting.
  ///
  /// In de, this message translates to:
  /// **'Verbinde …'**
  String get joinConnecting;

  /// No description provided for @joinSuccess.
  ///
  /// In de, this message translates to:
  /// **'Verbunden mit {name}'**
  String joinSuccess(String name);

  /// No description provided for @joinSavedNotReached.
  ///
  /// In de, this message translates to:
  /// **'Beigetreten. Das andere Gerät war gerade nicht erreichbar — abgeglichen wird, sobald beide im selben WLAN sind.'**
  String get joinSavedNotReached;

  /// No description provided for @syncOff.
  ///
  /// In de, this message translates to:
  /// **'Noch nicht geteilt'**
  String get syncOff;

  /// No description provided for @syncSearching.
  ///
  /// In de, this message translates to:
  /// **'Suche Geräte im WLAN …'**
  String get syncSearching;

  /// No description provided for @syncNearby.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Gerät verbunden} other{{count} Geräte verbunden}}'**
  String syncNearby(int count);

  /// No description provided for @syncNever.
  ///
  /// In de, this message translates to:
  /// **'Noch nie abgeglichen'**
  String get syncNever;

  /// No description provided for @syncLast.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt abgeglichen: {time}'**
  String syncLast(String time);

  /// No description provided for @syncNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt abgleichen'**
  String get syncNow;

  /// No description provided for @syncDone.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Alles aktuell} =1{1 Änderung übernommen} other{{count} Änderungen übernommen}}'**
  String syncDone(int count);

  /// No description provided for @syncDevice.
  ///
  /// In de, this message translates to:
  /// **'Gerät'**
  String get syncDevice;

  /// No description provided for @syncLive.
  ///
  /// In de, this message translates to:
  /// **'Live mit anderen Geräten'**
  String get syncLive;

  /// No description provided for @onboardingWelcome.
  ///
  /// In de, this message translates to:
  /// **'Willkommen zu Hause'**
  String get onboardingWelcome;

  /// No description provided for @onboardingIntro.
  ///
  /// In de, this message translates to:
  /// **'Aufgaben, Müllkalender und Wäsche — fair verteilt in der Familie, ohne Konto, alles bleibt bei euch.'**
  String get onboardingIntro;

  /// No description provided for @onboardingName.
  ///
  /// In de, this message translates to:
  /// **'Wie heißt du?'**
  String get onboardingName;

  /// No description provided for @onboardingStart.
  ///
  /// In de, this message translates to:
  /// **'Neuen Haushalt einrichten'**
  String get onboardingStart;

  /// No description provided for @onboardingJoin.
  ///
  /// In de, this message translates to:
  /// **'Bestehendem Haushalt beitreten'**
  String get onboardingJoin;

  /// No description provided for @onboardingJoinHint.
  ///
  /// In de, this message translates to:
  /// **'Jemand aus deiner Familie nutzt die App schon? Dann scanne den QR-Code von dessen Gerät (Familienserver oder WLAN).'**
  String get onboardingJoinHint;

  /// No description provided for @onboardingChores.
  ///
  /// In de, this message translates to:
  /// **'Was fällt bei euch an?'**
  String get onboardingChores;

  /// No description provided for @onboardingChoresHint.
  ///
  /// In de, this message translates to:
  /// **'Antippen, was passt. Intervalle lassen sich später ändern.'**
  String get onboardingChoresHint;

  /// No description provided for @onboardingFinish.
  ///
  /// In de, this message translates to:
  /// **'Los geht’s'**
  String get onboardingFinish;

  /// No description provided for @onboardingPeople.
  ///
  /// In de, this message translates to:
  /// **'Wer gehört dazu?'**
  String get onboardingPeople;

  /// No description provided for @onboardingPeopleHint.
  ///
  /// In de, this message translates to:
  /// **'Lege die Personen an, auf die ihr Aufgaben verteilt — auch Kinder ohne eigenes Handy.'**
  String get onboardingPeopleHint;

  /// No description provided for @onboardingPeopleMore.
  ///
  /// In de, this message translates to:
  /// **'Mit Familienserver kommen die Profile der anderen Mai-Apps automatisch dazu.'**
  String get onboardingPeopleMore;

  /// No description provided for @profileKind.
  ///
  /// In de, this message translates to:
  /// **'Art'**
  String get profileKind;

  /// No description provided for @profileAdult.
  ///
  /// In de, this message translates to:
  /// **'Erwachsen'**
  String get profileAdult;

  /// No description provided for @profileChild.
  ///
  /// In de, this message translates to:
  /// **'Kind'**
  String get profileChild;

  /// No description provided for @profilePet.
  ///
  /// In de, this message translates to:
  /// **'Haustier'**
  String get profilePet;

  /// No description provided for @hubTitle.
  ///
  /// In de, this message translates to:
  /// **'Familienserver'**
  String get hubTitle;

  /// No description provided for @hubConnect.
  ///
  /// In de, this message translates to:
  /// **'Mit Familienserver verbinden'**
  String get hubConnect;

  /// No description provided for @hubConnectedTo.
  ///
  /// In de, this message translates to:
  /// **'Verbunden mit {server}'**
  String hubConnectedTo(String server);

  /// No description provided for @hubIntroShort.
  ///
  /// In de, this message translates to:
  /// **'Optional: über euren eigenen Server mit der ganzen Familie teilen'**
  String get hubIntroShort;

  /// No description provided for @hubIntro.
  ///
  /// In de, this message translates to:
  /// **'Mit einem eigenen Familienserver (Mai Hub) teilt ihr Aufgaben, Müllkalender und Wäsche mit allen Familienmitgliedern — auch unterwegs. Alles wird auf dem Gerät verschlüsselt; der Server sieht nur unlesbare Daten. Ohne Server funktioniert die App genauso, nur eben auf diesem Gerät bzw. im WLAN.'**
  String get hubIntro;

  /// No description provided for @hubStatusError.
  ///
  /// In de, this message translates to:
  /// **'Familienserver nicht erreichbar'**
  String get hubStatusError;

  /// No description provided for @hubStatusConnected.
  ///
  /// In de, this message translates to:
  /// **'Mit dem Familienserver abgeglichen'**
  String get hubStatusConnected;

  /// No description provided for @hubSyncing.
  ///
  /// In de, this message translates to:
  /// **'Gleicht ab …'**
  String get hubSyncing;

  /// No description provided for @hubWaiting.
  ///
  /// In de, this message translates to:
  /// **'Warte auf Freigabe durch ein Familienmitglied'**
  String get hubWaiting;

  /// No description provided for @hubWaitingHint.
  ///
  /// In de, this message translates to:
  /// **'Sobald jemand aus der Familie die App öffnet, werden die Schlüssel für dich freigegeben. Bis dahin bleiben deine Daten auf diesem Gerät.'**
  String get hubWaitingHint;

  /// No description provided for @hubErrorUnreachable.
  ///
  /// In de, this message translates to:
  /// **'Server nicht erreichbar. Adresse und Internetverbindung prüfen.'**
  String get hubErrorUnreachable;

  /// No description provided for @hubErrorIncompatible.
  ///
  /// In de, this message translates to:
  /// **'Unter dieser Adresse läuft kein passender Mai Hub.'**
  String get hubErrorIncompatible;

  /// No description provided for @hubErrorHandle.
  ///
  /// In de, this message translates to:
  /// **'Dieser Kontoname ist ungültig oder schon vergeben.'**
  String get hubErrorHandle;

  /// No description provided for @hubErrorCode.
  ///
  /// In de, this message translates to:
  /// **'Der Code stimmt nicht oder ist abgelaufen.'**
  String get hubErrorCode;

  /// No description provided for @hubErrorFingerprint.
  ///
  /// In de, this message translates to:
  /// **'Beigetreten, aber der Sicherheitscode passte nicht. Vergleicht ihn bitte persönlich.'**
  String get hubErrorFingerprint;

  /// No description provided for @hubErrorIdentity.
  ///
  /// In de, this message translates to:
  /// **'Der Schlüssel eines Familienmitglieds hat sich geändert. Bitte den Sicherheitscode vergleichen, bevor ihr weiter teilt.'**
  String get hubErrorIdentity;

  /// No description provided for @hubErrorRecovery.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellung fehlgeschlagen. Kontoname und Schlüssel prüfen.'**
  String get hubErrorRecovery;

  /// No description provided for @hubErrorLink.
  ///
  /// In de, this message translates to:
  /// **'Der Kopplungs-Code ist abgelaufen oder wurde schon benutzt.'**
  String get hubErrorLink;

  /// No description provided for @hubErrorServer.
  ///
  /// In de, this message translates to:
  /// **'Der Familienserver hat einen Fehler gemeldet.'**
  String get hubErrorServer;

  /// No description provided for @hubScanInvite.
  ///
  /// In de, this message translates to:
  /// **'Einladung scannen'**
  String get hubScanInvite;

  /// No description provided for @hubScanInviteHint.
  ///
  /// In de, this message translates to:
  /// **'QR-Code eines Familienmitglieds oder eines eigenen Geräts'**
  String get hubScanInviteHint;

  /// No description provided for @hubScanJoinHint.
  ///
  /// In de, this message translates to:
  /// **'Einer weiteren Familie beitreten oder Gerät koppeln'**
  String get hubScanJoinHint;

  /// No description provided for @hubSetupNew.
  ///
  /// In de, this message translates to:
  /// **'Neuen Server einrichten'**
  String get hubSetupNew;

  /// No description provided for @hubSetupNewHint.
  ///
  /// In de, this message translates to:
  /// **'Du bist die erste Person auf eurem Server (Code aus dem Server-Log)'**
  String get hubSetupNewHint;

  /// No description provided for @hubEnterCode.
  ///
  /// In de, this message translates to:
  /// **'Einladungscode eingeben'**
  String get hubEnterCode;

  /// No description provided for @hubEnterCodeHint.
  ///
  /// In de, this message translates to:
  /// **'Statt QR-Code: Adresse und Code von Hand'**
  String get hubEnterCodeHint;

  /// No description provided for @hubRecover.
  ///
  /// In de, this message translates to:
  /// **'Konto wiederherstellen'**
  String get hubRecover;

  /// No description provided for @hubRecoverHint.
  ///
  /// In de, this message translates to:
  /// **'Alle Geräte verloren? Mit dem Wiederherstellungsschlüssel'**
  String get hubRecoverHint;

  /// No description provided for @hubFamily.
  ///
  /// In de, this message translates to:
  /// **'Familie'**
  String get hubFamily;

  /// No description provided for @hubInvite.
  ///
  /// In de, this message translates to:
  /// **'Familienmitglied einladen'**
  String get hubInvite;

  /// No description provided for @hubInviteHint.
  ///
  /// In de, this message translates to:
  /// **'QR-Code zum Scannen auf dem anderen Handy'**
  String get hubInviteHint;

  /// No description provided for @hubLinkDevice.
  ///
  /// In de, this message translates to:
  /// **'Weiteres Gerät koppeln'**
  String get hubLinkDevice;

  /// No description provided for @hubLinkDeviceHint.
  ///
  /// In de, this message translates to:
  /// **'Eigenes Tablet oder eine andere Mai-App mit deinem Konto verbinden'**
  String get hubLinkDeviceHint;

  /// No description provided for @hubSafety.
  ///
  /// In de, this message translates to:
  /// **'Sicherheit'**
  String get hubSafety;

  /// No description provided for @hubFingerprint.
  ///
  /// In de, this message translates to:
  /// **'Dein Sicherheitscode'**
  String get hubFingerprint;

  /// No description provided for @hubRecoveryCreate.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellungsschlüssel erstellen'**
  String get hubRecoveryCreate;

  /// No description provided for @hubRecoveryCreateHint.
  ///
  /// In de, this message translates to:
  /// **'Ohne ihn sind bei Verlust aller Geräte die geteilten Daten weg'**
  String get hubRecoveryCreateHint;

  /// No description provided for @hubDisconnect.
  ///
  /// In de, this message translates to:
  /// **'Verbindung trennen'**
  String get hubDisconnect;

  /// No description provided for @hubDisconnectHint.
  ///
  /// In de, this message translates to:
  /// **'Daten bleiben auf diesem Gerät'**
  String get hubDisconnectHint;

  /// No description provided for @hubDisconnectConfirm.
  ///
  /// In de, this message translates to:
  /// **'Dieses Gerät gleicht danach nicht mehr mit dem Familienserver ab. Deine Daten bleiben hier; die der anderen auch bei ihnen.'**
  String get hubDisconnectConfirm;

  /// No description provided for @hubFamilyName.
  ///
  /// In de, this message translates to:
  /// **'Name der Familie'**
  String get hubFamilyName;

  /// No description provided for @hubFamilyNameHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Familie Beispiel'**
  String get hubFamilyNameHint;

  /// No description provided for @hubInviteShow.
  ///
  /// In de, this message translates to:
  /// **'Lass das neue Familienmitglied diesen Code in der Haushalt-App scannen (Familie & Einstellungen → Familienserver → Einladung scannen). Gültig 3 Tage, einmal verwendbar.'**
  String get hubInviteShow;

  /// No description provided for @hubInviteFingerprint.
  ///
  /// In de, this message translates to:
  /// **'Sicherheitscode zum Vergleichen: {code}'**
  String hubInviteFingerprint(String code);

  /// No description provided for @hubLinkShow.
  ///
  /// In de, this message translates to:
  /// **'Scanne diesen Code auf dem anderen Gerät oder in der anderen Mai-App. Gültig 10 Minuten.'**
  String get hubLinkShow;

  /// No description provided for @hubLinkWarning.
  ///
  /// In de, this message translates to:
  /// **'Wer diesen Code scannt, bekommt Zugriff auf dein Konto. Nur auf eigenen Geräten verwenden.'**
  String get hubLinkWarning;

  /// No description provided for @hubRecoveryTitle.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellungsschlüssel'**
  String get hubRecoveryTitle;

  /// No description provided for @hubRecoveryText.
  ///
  /// In de, this message translates to:
  /// **'Schreib diesen Schlüssel auf oder drucke ihn aus und bewahre ihn sicher auf. Er wird nur jetzt angezeigt.'**
  String get hubRecoveryText;

  /// No description provided for @hubCopy.
  ///
  /// In de, this message translates to:
  /// **'Kopieren'**
  String get hubCopy;

  /// No description provided for @hubRecoveryDone.
  ///
  /// In de, this message translates to:
  /// **'Notiert'**
  String get hubRecoveryDone;

  /// No description provided for @hubSetupCode.
  ///
  /// In de, this message translates to:
  /// **'Einrichtungscode'**
  String get hubSetupCode;

  /// No description provided for @hubInviteCode.
  ///
  /// In de, this message translates to:
  /// **'Einladungscode'**
  String get hubInviteCode;

  /// No description provided for @hubRecoveryKey.
  ///
  /// In de, this message translates to:
  /// **'Wiederherstellungsschlüssel'**
  String get hubRecoveryKey;

  /// No description provided for @hubServer.
  ///
  /// In de, this message translates to:
  /// **'Adresse des Servers'**
  String get hubServer;

  /// No description provided for @hubHandle.
  ///
  /// In de, this message translates to:
  /// **'Kontoname'**
  String get hubHandle;

  /// No description provided for @hubHandleHint.
  ///
  /// In de, this message translates to:
  /// **'Kleinbuchstaben, Ziffern, Punkt oder Bindestrich'**
  String get hubHandleHint;

  /// No description provided for @hubPrivacyNote.
  ///
  /// In de, this message translates to:
  /// **'Die App verbindet sich nur mit dieser Adresse. Inhalte werden auf dem Gerät verschlüsselt; der Server kann sie nicht lesen.'**
  String get hubPrivacyNote;

  /// No description provided for @hubJoinTitle.
  ///
  /// In de, this message translates to:
  /// **'Familie beitreten'**
  String get hubJoinTitle;

  /// No description provided for @hubJoinFamily.
  ///
  /// In de, this message translates to:
  /// **'{name} beitreten'**
  String hubJoinFamily(String name);

  /// No description provided for @hubJoin.
  ///
  /// In de, this message translates to:
  /// **'Beitreten'**
  String get hubJoin;

  /// No description provided for @hubJoined.
  ///
  /// In de, this message translates to:
  /// **'Mit dem Familienserver verbunden'**
  String get hubJoined;

  /// No description provided for @aiTitle.
  ///
  /// In de, this message translates to:
  /// **'KI (optional)'**
  String get aiTitle;

  /// No description provided for @aiEnable.
  ///
  /// In de, this message translates to:
  /// **'KI über den Familienserver'**
  String get aiEnable;

  /// No description provided for @aiEnableHint.
  ///
  /// In de, this message translates to:
  /// **'Z. B. Aufgaben fair verteilen. Standard: aus'**
  String get aiEnableHint;

  /// No description provided for @aiConsentTitle.
  ///
  /// In de, this message translates to:
  /// **'KI einschalten?'**
  String get aiConsentTitle;

  /// No description provided for @aiConsentText.
  ///
  /// In de, this message translates to:
  /// **'Für KI-Vorschläge geht die Anfrage (Aufgaben, Aufwand, Personen nur als Kürzel) im Klartext an euren Familienserver und wird dort nicht gespeichert. Du entscheidest jedes Mal, ob du einen Vorschlag übernimmst.'**
  String get aiConsentText;

  /// No description provided for @aiConsentAccept.
  ///
  /// In de, this message translates to:
  /// **'Einschalten'**
  String get aiConsentAccept;

  /// No description provided for @aiError.
  ///
  /// In de, this message translates to:
  /// **'Die KI hat gerade keinen brauchbaren Vorschlag geliefert.'**
  String get aiError;

  /// No description provided for @aiSuggestionHint.
  ///
  /// In de, this message translates to:
  /// **'Vorschlag der KI — erst nach „Übernehmen“ ändert sich etwas.'**
  String get aiSuggestionHint;

  /// No description provided for @hubErrorInsecure.
  ///
  /// In de, this message translates to:
  /// **'Der Familienserver muss über HTTPS erreichbar sein.'**
  String get hubErrorInsecure;

  /// No description provided for @laundryWashing.
  ///
  /// In de, this message translates to:
  /// **'Wäscht noch {minutes} min'**
  String laundryWashing(int minutes);

  /// No description provided for @laundryReadyToHang.
  ///
  /// In de, this message translates to:
  /// **'Fertig – aufhängen'**
  String get laundryReadyToHang;

  /// No description provided for @laundryDrying.
  ///
  /// In de, this message translates to:
  /// **'Trocknet'**
  String get laundryDrying;

  /// No description provided for @laundryReadyToPutAway.
  ///
  /// In de, this message translates to:
  /// **'Trocken – wegräumen'**
  String get laundryReadyToPutAway;

  /// No description provided for @laundryDone.
  ///
  /// In de, this message translates to:
  /// **'Weggeräumt'**
  String get laundryDone;

  /// No description provided for @laundryEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine Wäsche unterwegs'**
  String get laundryEmpty;

  /// No description provided for @laundryEmptyHint.
  ///
  /// In de, this message translates to:
  /// **'Starte einen Waschgang — die App erinnert, wenn er fertig ist, und zeigt, wer aufhängt.'**
  String get laundryEmptyHint;

  /// No description provided for @laundryPrograms.
  ///
  /// In de, this message translates to:
  /// **'Waschprogramme'**
  String get laundryPrograms;

  /// No description provided for @laundryStart.
  ///
  /// In de, this message translates to:
  /// **'Waschgang starten'**
  String get laundryStart;

  /// No description provided for @laundryStartTitle.
  ///
  /// In de, this message translates to:
  /// **'Welches Programm?'**
  String get laundryStartTitle;

  /// No description provided for @laundryDoneToday.
  ///
  /// In de, this message translates to:
  /// **'Heute weggeräumt'**
  String get laundryDoneToday;

  /// No description provided for @laundryHang.
  ///
  /// In de, this message translates to:
  /// **'Aufhängen'**
  String get laundryHang;

  /// No description provided for @laundryPutAway.
  ///
  /// In de, this message translates to:
  /// **'Wegräumen'**
  String get laundryPutAway;

  /// No description provided for @laundryWho.
  ///
  /// In de, this message translates to:
  /// **'Wer kümmert sich?'**
  String get laundryWho;

  /// No description provided for @laundryDeleted.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ gelöscht'**
  String laundryDeleted(String name);

  /// No description provided for @laundryHangLine.
  ///
  /// In de, this message translates to:
  /// **'Aufgehängt (Wäscheständer)'**
  String get laundryHangLine;

  /// No description provided for @laundryDryer.
  ///
  /// In de, this message translates to:
  /// **'In den Trockner'**
  String get laundryDryer;

  /// No description provided for @laundryMinutes.
  ///
  /// In de, this message translates to:
  /// **'{minutes} min'**
  String laundryMinutes(int minutes);

  /// No description provided for @laundryUpdated.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ weiter'**
  String laundryUpdated(String name);

  /// No description provided for @laundryStarted.
  ///
  /// In de, this message translates to:
  /// **'Gestartet — fertig gegen {time}'**
  String laundryStarted(String time);

  /// No description provided for @laundryProgramAdd.
  ///
  /// In de, this message translates to:
  /// **'Programm hinzufügen'**
  String get laundryProgramAdd;

  /// No description provided for @laundryProgramMinutes.
  ///
  /// In de, this message translates to:
  /// **'Dauer in Minuten'**
  String get laundryProgramMinutes;

  /// No description provided for @progQuick.
  ///
  /// In de, this message translates to:
  /// **'Kurzprogramm'**
  String get progQuick;

  /// No description provided for @progColors.
  ///
  /// In de, this message translates to:
  /// **'Buntwäsche 40°'**
  String get progColors;

  /// No description provided for @progWhites.
  ///
  /// In de, this message translates to:
  /// **'Weißwäsche 60°'**
  String get progWhites;

  /// No description provided for @progDelicate.
  ///
  /// In de, this message translates to:
  /// **'Feinwäsche'**
  String get progDelicate;

  /// No description provided for @progTowels.
  ///
  /// In de, this message translates to:
  /// **'Handtücher & Bettwäsche'**
  String get progTowels;

  /// No description provided for @progDryer.
  ///
  /// In de, this message translates to:
  /// **'Trockner'**
  String get progDryer;

  /// No description provided for @progCustom.
  ///
  /// In de, this message translates to:
  /// **'Eigenes Programm'**
  String get progCustom;

  /// No description provided for @todayMorning.
  ///
  /// In de, this message translates to:
  /// **'Guten Morgen, {name}'**
  String todayMorning(String name);

  /// No description provided for @todayDay.
  ///
  /// In de, this message translates to:
  /// **'Hallo, {name}'**
  String todayDay(String name);

  /// No description provided for @todayEvening.
  ///
  /// In de, this message translates to:
  /// **'Guten Abend, {name}'**
  String todayEvening(String name);

  /// No description provided for @todayChores.
  ///
  /// In de, this message translates to:
  /// **'Heute dran'**
  String get todayChores;

  /// No description provided for @todayAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get todayAll;

  /// No description provided for @todayNothingDue.
  ///
  /// In de, this message translates to:
  /// **'Nichts Dringendes — genießt den Tag.'**
  String get todayNothingDue;

  /// No description provided for @reminderChannel.
  ///
  /// In de, this message translates to:
  /// **'Haushalt'**
  String get reminderChannel;

  /// No description provided for @reminderChoresTitle.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Heute dran: 1 Aufgabe} other{Heute dran: {count} Aufgaben}}'**
  String reminderChoresTitle(int count);

  /// No description provided for @reminderWasteTitle.
  ///
  /// In de, this message translates to:
  /// **'Morgen ist Abholung'**
  String get reminderWasteTitle;

  /// No description provided for @reminderLaundryWashed.
  ///
  /// In de, this message translates to:
  /// **'Wäsche ist fertig – aufhängen'**
  String get reminderLaundryWashed;

  /// No description provided for @reminderLaundryDry.
  ///
  /// In de, this message translates to:
  /// **'Wäsche ist trocken – wegräumen'**
  String get reminderLaundryDry;

  /// No description provided for @widgetOverdue.
  ///
  /// In de, this message translates to:
  /// **'überfällig'**
  String get widgetOverdue;

  /// No description provided for @widgetTomorrow.
  ///
  /// In de, this message translates to:
  /// **'Morgen'**
  String get widgetTomorrow;

  /// No description provided for @widgetLaundryWashingUntil.
  ///
  /// In de, this message translates to:
  /// **'Wäscht bis %s'**
  String get widgetLaundryWashingUntil;

  /// No description provided for @widgetLaundryDryingUntil.
  ///
  /// In de, this message translates to:
  /// **'Trocknet bis %s'**
  String get widgetLaundryDryingUntil;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
