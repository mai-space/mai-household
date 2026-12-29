// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get backupTitle => 'Sicherung';

  @override
  String get backupIntro =>
      'Alle Listen, Aufgaben, Rezepte und Einstellungen verschlüsselt in einer Datei — für ein neues Handy oder zur Vorsorge. Ohne Passwort ist sie nicht lesbar.';

  @override
  String get backupCreate => 'Sichern';

  @override
  String get backupRestore => 'Wiederherstellen';

  @override
  String get backupCreated => 'Sicherung erstellt';

  @override
  String get backupFailed => 'Das hat leider nicht geklappt.';

  @override
  String get backupPassphrase => 'Passwort';

  @override
  String get backupPassphraseCreateHint =>
      'Wähle ein Passwort für die Sicherung. Ohne dieses Passwort lässt sie sich nicht wiederherstellen — gut merken!';

  @override
  String get backupPassphraseRestoreHint => 'Passwort der Sicherung';

  @override
  String get backupPassphraseRepeat => 'Passwort wiederholen';

  @override
  String get backupPassphraseMismatch => 'Die Passwörter stimmen nicht überein';

  @override
  String get backupPassphraseTooShort => 'Mindestens 8 Zeichen';

  @override
  String get backupPick => 'Sicherung auswählen';

  @override
  String get backupReplace => 'Ersetzen';

  @override
  String get backupRestoreConfirmTitle => 'Alle Daten ersetzen?';

  @override
  String get backupRestoreConfirmText =>
      'Einkaufsliste, Aufgaben, Rezepte und Einstellungen auf diesem Gerät werden durch die Sicherung ersetzt. Teilt ihr den Haushalt, gleichen sich die Geräte danach wieder ab — neuere Änderungen der anderen bleiben erhalten.';

  @override
  String backupRestored(String date) {
    return 'Sicherung vom $date wiederhergestellt';
  }

  @override
  String get backupShareSubject => 'Haushalt-Sicherung';

  @override
  String get backupTooNew =>
      'Diese Sicherung stammt aus einer neueren App-Version. Bitte aktualisiere die App.';

  @override
  String get backupUnsupported => 'Sicherungen sind hier nicht verfügbar.';

  @override
  String get backupWrongApp => 'Das ist keine Sicherung der Haushalt-App.';

  @override
  String get backupContinue => 'Weiter';

  @override
  String get onboardingRestore => 'Ich habe eine Sicherung';

  @override
  String get backupTooOld =>
      'Diese Sicherung stammt aus der Vorabversion (mit Küche und Einkauf) und lässt sich nicht mehr übernehmen.';

  @override
  String get areaGeneral => 'Ganze Wohnung';

  @override
  String get areaKitchen => 'Küche';

  @override
  String get areaBath => 'Bad';

  @override
  String get areaLiving => 'Wohnzimmer';

  @override
  String get areaBedroom => 'Schlafzimmer';

  @override
  String get areaLaundry => 'Wäsche';

  @override
  String get areaOutside => 'Draußen';

  @override
  String get tplVacuum => 'Staubsaugen';

  @override
  String get tplMop => 'Boden wischen';

  @override
  String get tplDust => 'Staub wischen';

  @override
  String get tplTrash => 'Mülleimer leeren';

  @override
  String get tplDishwasher => 'Spülmaschine ausräumen';

  @override
  String get tplFridge => 'Kühlschrank auswischen';

  @override
  String get tplStove => 'Herd & Ofen reinigen';

  @override
  String get tplBathroom => 'Bad putzen';

  @override
  String get tplTowels => 'Handtücher wechseln';

  @override
  String get tplDrain => 'Abfluss reinigen';

  @override
  String get tplBedding => 'Bettwäsche wechseln';

  @override
  String get tplLaundry => 'Wäsche waschen';

  @override
  String get tplPlants => 'Pflanzen gießen';

  @override
  String get tplGlass => 'Altglas wegbringen';

  @override
  String get tplWindows => 'Fenster putzen';

  @override
  String get wasteResidual => 'Restmüll';

  @override
  String get wasteOrganic => 'Bio';

  @override
  String get wastePaper => 'Papier';

  @override
  String get wastePackaging => 'Gelber Sack';

  @override
  String get wasteGlass => 'Glas';

  @override
  String get wasteOther => 'Sonstiges';

  @override
  String get tplIroning => 'Bügeln';

  @override
  String get tplLaundryFold => 'Wäsche zusammenlegen';

  @override
  String get choreAdd => 'Aufgabe';

  @override
  String get choreEdit => 'Aufgabe bearbeiten';

  @override
  String get choreAll => 'Alle';

  @override
  String get choreMine => 'Meine';

  @override
  String get choreAnyone => 'Wer Zeit hat';

  @override
  String get choreArea => 'Bereich';

  @override
  String choreCompleted(String name) {
    return '„$name“ erledigt — danke!';
  }

  @override
  String choreDeleted(String name) {
    return '„$name“ gelöscht';
  }

  @override
  String get choreDone => 'Erledigt';

  @override
  String choreDoneBy(String name) {
    return '$name hat’s gemacht';
  }

  @override
  String get choreDoneByMe => 'Hab ich gemacht';

  @override
  String get choreDoneTodayAlready => 'Heute schon erledigt';

  @override
  String choreDueIn(int count) {
    return 'in $count Tagen';
  }

  @override
  String choreDueSince(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'seit $count Tagen dran',
      one: 'seit gestern dran',
    );
    return '$_temp0';
  }

  @override
  String get choreDueToday => 'heute dran';

  @override
  String get choreDueTomorrow => 'morgen';

  @override
  String get choreEffort => 'Aufwand';

  @override
  String choreEffortMinutes(int count) {
    return '~$count min';
  }

  @override
  String get choreEmptyTitle => 'Nichts zu tun';

  @override
  String get choreEmptyMessage =>
      'Lege Aufgaben an — z. B. Staubsaugen alle 7 Tage. Die App zeigt dann, wann es wieder dran ist.';

  @override
  String choreEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'alle $count Tage',
      one: 'täglich',
    );
    return '$_temp0';
  }

  @override
  String get choreFloatingHint =>
      'Gezählt ab der letzten Erledigung — wer später putzt, verschiebt den nächsten Termin.';

  @override
  String get choreHistory => 'Zuletzt erledigt';

  @override
  String get choreName => 'Was ist zu tun?';

  @override
  String get choreNameHint => 'z. B. Bad putzen';

  @override
  String get choreNoDate => 'Ohne Datum';

  @override
  String get choreRemind => 'In der Tageszusammenfassung';

  @override
  String get choreRemindHint =>
      'Eine gebündelte Erinnerung pro Tag — kein Dauer-Ping.';

  @override
  String get choreRepeat => 'Wiederholung';

  @override
  String get choreRepeatFloating => 'Regelmäßig';

  @override
  String get choreRepeatWeekly => 'Wochentage';

  @override
  String get choreRepeatOnce => 'Einmalig';

  @override
  String get choreRotating => 'Reihum';

  @override
  String get choreRotatingHint =>
      'Nach jedem Erledigen ist die nächste Person dran (pausierte werden übersprungen).';

  @override
  String get choreSectionDue => 'Jetzt dran';

  @override
  String get choreSectionSoon => 'Diese Woche';

  @override
  String get choreSectionLater => 'Später';

  @override
  String get choreSnooze => 'Heute nicht';

  @override
  String get choreWho => 'Wer?';

  @override
  String get fairnessTitle => 'Wer hat was gemacht';

  @override
  String get fairnessWeek => '7 Tage';

  @override
  String get fairnessMonth => '30 Tage';

  @override
  String get fairnessIntro =>
      'Aufwand in Minuten — zum Ausgleichen, nicht zum Vergleichen.';

  @override
  String get fairnessEmpty => 'Noch nichts erledigt in diesem Zeitraum.';

  @override
  String fairnessMinutes(int count) {
    return '$count min';
  }

  @override
  String get fairnessRecent => 'Zuletzt';

  @override
  String get wasteTitle => 'Müllabfuhr';

  @override
  String get wasteAdd => 'Termine hinzufügen';

  @override
  String get wasteImport => 'Abfallkalender importieren (.ics)';

  @override
  String wasteImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine hinzugefügt',
      one: '1 Termin hinzugefügt',
      zero: 'Keine neuen Termine',
    );
    return '$_temp0';
  }

  @override
  String get wasteEmptyTitle => 'Noch keine Abfuhrtermine';

  @override
  String get wasteEmptyMessage =>
      'Lade den Abfallkalender deiner Stadt als .ics herunter und importiere ihn — oder trage den Rhythmus selbst ein. Erinnerung kommt am Vorabend.';

  @override
  String get wasteFirstDate => 'Nächste Abholung';

  @override
  String get wasteRepeat => 'Rhythmus';

  @override
  String get wasteOnce => 'Einmalig';

  @override
  String get wasteWeekly => 'Wöchentlich';

  @override
  String get wasteBiweekly => 'Alle 2 Wochen';

  @override
  String get wasteFourWeekly => 'Alle 4 Wochen';

  @override
  String get wasteToday => 'Heute wird abgeholt';

  @override
  String get wasteTomorrow => 'Morgen früh rausstellen';

  @override
  String get wasteNobody => 'Wer Zeit hat';

  @override
  String wasteAssign(String name) {
    return '$name stellt raus';
  }

  @override
  String get wasteDeleteFuture => 'Alle künftigen Termine löschen';

  @override
  String get fairSplit => 'Fair verteilen';

  @override
  String get fairSplitAi => 'Mit KI vorschlagen';

  @override
  String get fairSplitNothing =>
      'Keine wiederkehrenden Aufgaben zum Verteilen.';

  @override
  String get fairSplitApplied => 'Zuständigkeiten übernommen';

  @override
  String get fairSplitApply => 'Übernehmen';

  @override
  String get appTitle => 'Haushalt';

  @override
  String get commonAdd => 'Hinzufügen';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonDelete => 'Löschen';

  @override
  String get commonEdit => 'Bearbeiten';

  @override
  String get commonNext => 'Weiter';

  @override
  String get commonRename => 'Umbenennen';

  @override
  String get commonSave => 'Speichern';

  @override
  String get commonUndo => 'Rückgängig';

  @override
  String get tabToday => 'Heute';

  @override
  String get tabChores => 'Aufgaben';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get commonUnderstood => 'Verstanden';

  @override
  String get keyUnavailableTitle => 'Daten gerade nicht lesbar';

  @override
  String get keyUnavailableText =>
      'Der Schlüssel deiner verschlüsselten Daten ist gerade nicht erreichbar. Deine Daten sind sicher — versuch es gleich noch einmal oder starte das Gerät neu.';

  @override
  String get unreadableTitle => 'Alte Daten nicht lesbar';

  @override
  String get unreadableText =>
      'Deine bisherigen Daten ließen sich auf diesem Gerät nicht mehr entschlüsseln und wurden beiseitegelegt. Teilst du den Haushalt mit anderen Geräten, kommen die gemeinsamen Listen beim nächsten Abgleich zurück.';

  @override
  String get tabLaundry => 'Wäsche';

  @override
  String get tabWaste => 'Müll';

  @override
  String get householdTitle => 'Familie & Einstellungen';

  @override
  String get householdPeople => 'Personen';

  @override
  String memberMe(String name) {
    return '$name (ich)';
  }

  @override
  String get memberAdd => 'Person hinzufügen';

  @override
  String get memberAddHint => 'Auch ohne eigenes Handy, z. B. Kinder';

  @override
  String get memberPaused => 'Pausiert (z. B. Urlaub)';

  @override
  String get memberPausedHint => 'Wird bei „Reihum“ übersprungen';

  @override
  String get memberRemove => 'Aus dem Haushalt entfernen';

  @override
  String get householdSharing => 'Ohne Server: im WLAN teilen';

  @override
  String get householdSharingIntro =>
      'Ohne Konto und ohne Server: Geräte im selben WLAN gleichen sich direkt und verschlüsselt ab, solange die App offen ist.';

  @override
  String get householdLeave => 'Haushalt verlassen';

  @override
  String get householdLeaveHint =>
      'Daten bleiben auf diesem Gerät, Teilen endet';

  @override
  String get householdLeaveConfirm =>
      'Dieses Gerät gleicht danach nicht mehr mit den anderen ab. Die Einträge bleiben hier als eigene Kopie erhalten.';

  @override
  String get householdReminders => 'Erinnerungen';

  @override
  String get remindersEnabled => 'Erinnerungen';

  @override
  String get remindersHint =>
      'Eine Tageszusammenfassung und Müll am Vorabend — sonst nichts.';

  @override
  String get remindersDenied =>
      'Benachrichtigungen sind in den Systemeinstellungen ausgeschaltet.';

  @override
  String get remindersSummary => 'Tageszusammenfassung';

  @override
  String get remindersWaste => 'Müll-Erinnerung (Vorabend)';

  @override
  String get householdAbout => 'Über die App';

  @override
  String get householdPrivacy =>
      'Alle Daten bleiben auf euren Geräten. Kein Konto nötig, keine Werbung, keine Analyse. Geteilt wird nur, wenn ihr es einschaltet: direkt im WLAN oder Ende-zu-Ende-verschlüsselt über euren eigenen Familienserver.';

  @override
  String get shareInviteTitle => 'Gerät hinzufügen';

  @override
  String get shareInviteSubtitle => 'QR-Code zeigen';

  @override
  String get shareInviteIntro =>
      'Öffne die App auf dem anderen Handy, wähle „QR-Code scannen“ und halte es hierauf. Beide Geräte müssen im selben WLAN sein.';

  @override
  String get shareNoWifi =>
      'Kein WLAN gefunden. Verbinde beide Geräte mit demselben WLAN.';

  @override
  String get shareWaiting => 'Warte auf das andere Gerät …';

  @override
  String shareJoined(String name) {
    return '$name ist dabei!';
  }

  @override
  String get shareSameWifi => 'Gleiches WLAN, App auf beiden Geräten offen';

  @override
  String get shareSecurityNote =>
      'Der Code enthält den Schlüssel eures Haushalts. Zeige ihn nur Menschen, die dazugehören.';

  @override
  String get scanTitle => 'QR-Code scannen';

  @override
  String get scanSubtitle => 'Einem Haushalt beitreten oder direkt abgleichen';

  @override
  String get scanHint => 'Auf dem anderen Gerät: Haushalt → Gerät hinzufügen';

  @override
  String joinTitle(String name) {
    return 'Haushalt von $name beitreten';
  }

  @override
  String get joinKeepQuestion =>
      'Auf diesem Gerät gibt es schon Einträge. Sollen sie in den gemeinsamen Haushalt übernommen werden?';

  @override
  String get joinKeepMine => 'Übernehmen';

  @override
  String get joinDiscardMine => 'Verwerfen';

  @override
  String get joinConnecting => 'Verbinde …';

  @override
  String joinSuccess(String name) {
    return 'Verbunden mit $name';
  }

  @override
  String get joinSavedNotReached =>
      'Beigetreten. Das andere Gerät war gerade nicht erreichbar — abgeglichen wird, sobald beide im selben WLAN sind.';

  @override
  String get syncOff => 'Noch nicht geteilt';

  @override
  String get syncSearching => 'Suche Geräte im WLAN …';

  @override
  String syncNearby(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte verbunden',
      one: '1 Gerät verbunden',
    );
    return '$_temp0';
  }

  @override
  String get syncNever => 'Noch nie abgeglichen';

  @override
  String syncLast(String time) {
    return 'Zuletzt abgeglichen: $time';
  }

  @override
  String get syncNow => 'Jetzt abgleichen';

  @override
  String syncDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Änderungen übernommen',
      one: '1 Änderung übernommen',
      zero: 'Alles aktuell',
    );
    return '$_temp0';
  }

  @override
  String get syncDevice => 'Gerät';

  @override
  String get syncLive => 'Live mit anderen Geräten';

  @override
  String get onboardingWelcome => 'Willkommen zu Hause';

  @override
  String get onboardingIntro =>
      'Aufgaben, Müllkalender und Wäsche — fair verteilt in der Familie, ohne Konto, alles bleibt bei euch.';

  @override
  String get onboardingName => 'Wie heißt du?';

  @override
  String get onboardingStart => 'Neuen Haushalt einrichten';

  @override
  String get onboardingJoin => 'Bestehendem Haushalt beitreten';

  @override
  String get onboardingJoinHint =>
      'Jemand aus deiner Familie nutzt die App schon? Dann scanne den QR-Code von dessen Gerät (Familienserver oder WLAN).';

  @override
  String get onboardingChores => 'Was fällt bei euch an?';

  @override
  String get onboardingChoresHint =>
      'Antippen, was passt. Intervalle lassen sich später ändern.';

  @override
  String get onboardingFinish => 'Los geht’s';

  @override
  String get onboardingPeople => 'Wer gehört dazu?';

  @override
  String get onboardingPeopleHint =>
      'Lege die Personen an, auf die ihr Aufgaben verteilt — auch Kinder ohne eigenes Handy.';

  @override
  String get onboardingPeopleMore =>
      'Mit Familienserver kommen die Profile der anderen Mai-Apps automatisch dazu.';

  @override
  String get profileKind => 'Art';

  @override
  String get profileAdult => 'Erwachsen';

  @override
  String get profileChild => 'Kind';

  @override
  String get profilePet => 'Haustier';

  @override
  String get hubTitle => 'Familienserver';

  @override
  String get hubConnect => 'Mit Familienserver verbinden';

  @override
  String hubConnectedTo(String server) {
    return 'Verbunden mit $server';
  }

  @override
  String get hubIntroShort =>
      'Optional: über euren eigenen Server mit der ganzen Familie teilen';

  @override
  String get hubIntro =>
      'Mit einem eigenen Familienserver (Mai Hub) teilt ihr Aufgaben, Müllkalender und Wäsche mit allen Familienmitgliedern — auch unterwegs. Alles wird auf dem Gerät verschlüsselt; der Server sieht nur unlesbare Daten. Ohne Server funktioniert die App genauso, nur eben auf diesem Gerät bzw. im WLAN.';

  @override
  String get hubStatusError => 'Familienserver nicht erreichbar';

  @override
  String get hubStatusConnected => 'Mit dem Familienserver abgeglichen';

  @override
  String get hubSyncing => 'Gleicht ab …';

  @override
  String get hubWaiting => 'Warte auf Freigabe durch ein Familienmitglied';

  @override
  String get hubWaitingHint =>
      'Sobald jemand aus der Familie die App öffnet, werden die Schlüssel für dich freigegeben. Bis dahin bleiben deine Daten auf diesem Gerät.';

  @override
  String get hubErrorUnreachable =>
      'Server nicht erreichbar. Adresse und Internetverbindung prüfen.';

  @override
  String get hubErrorIncompatible =>
      'Unter dieser Adresse läuft kein passender Mai Hub.';

  @override
  String get hubErrorHandle =>
      'Dieser Kontoname ist ungültig oder schon vergeben.';

  @override
  String get hubErrorCode => 'Der Code stimmt nicht oder ist abgelaufen.';

  @override
  String get hubErrorFingerprint =>
      'Beigetreten, aber der Sicherheitscode passte nicht. Vergleicht ihn bitte persönlich.';

  @override
  String get hubErrorIdentity =>
      'Der Schlüssel eines Familienmitglieds hat sich geändert. Bitte den Sicherheitscode vergleichen, bevor ihr weiter teilt.';

  @override
  String get hubErrorRecovery =>
      'Wiederherstellung fehlgeschlagen. Kontoname und Schlüssel prüfen.';

  @override
  String get hubErrorLink =>
      'Der Kopplungs-Code ist abgelaufen oder wurde schon benutzt.';

  @override
  String get hubErrorServer => 'Der Familienserver hat einen Fehler gemeldet.';

  @override
  String get hubScanInvite => 'Einladung scannen';

  @override
  String get hubScanInviteHint =>
      'QR-Code eines Familienmitglieds oder eines eigenen Geräts';

  @override
  String get hubScanJoinHint =>
      'Einer weiteren Familie beitreten oder Gerät koppeln';

  @override
  String get hubSetupNew => 'Neuen Server einrichten';

  @override
  String get hubSetupNewHint =>
      'Du bist die erste Person auf eurem Server (Code aus dem Server-Log)';

  @override
  String get hubEnterCode => 'Einladungscode eingeben';

  @override
  String get hubEnterCodeHint => 'Statt QR-Code: Adresse und Code von Hand';

  @override
  String get hubRecover => 'Konto wiederherstellen';

  @override
  String get hubRecoverHint =>
      'Alle Geräte verloren? Mit dem Wiederherstellungsschlüssel';

  @override
  String get hubFamily => 'Familie';

  @override
  String get hubInvite => 'Familienmitglied einladen';

  @override
  String get hubInviteHint => 'QR-Code zum Scannen auf dem anderen Handy';

  @override
  String get hubLinkDevice => 'Weiteres Gerät koppeln';

  @override
  String get hubLinkDeviceHint =>
      'Eigenes Tablet oder eine andere Mai-App mit deinem Konto verbinden';

  @override
  String get hubSafety => 'Sicherheit';

  @override
  String get hubFingerprint => 'Dein Sicherheitscode';

  @override
  String get hubRecoveryCreate => 'Wiederherstellungsschlüssel erstellen';

  @override
  String get hubRecoveryCreateHint =>
      'Ohne ihn sind bei Verlust aller Geräte die geteilten Daten weg';

  @override
  String get hubDisconnect => 'Verbindung trennen';

  @override
  String get hubDisconnectHint => 'Daten bleiben auf diesem Gerät';

  @override
  String get hubDisconnectConfirm =>
      'Dieses Gerät gleicht danach nicht mehr mit dem Familienserver ab. Deine Daten bleiben hier; die der anderen auch bei ihnen.';

  @override
  String get hubFamilyName => 'Name der Familie';

  @override
  String get hubFamilyNameHint => 'z. B. Familie Beispiel';

  @override
  String get hubInviteShow =>
      'Lass das neue Familienmitglied diesen Code in der Haushalt-App scannen (Familie & Einstellungen → Familienserver → Einladung scannen). Gültig 3 Tage, einmal verwendbar.';

  @override
  String hubInviteFingerprint(String code) {
    return 'Sicherheitscode zum Vergleichen: $code';
  }

  @override
  String get hubLinkShow =>
      'Scanne diesen Code auf dem anderen Gerät oder in der anderen Mai-App. Gültig 10 Minuten.';

  @override
  String get hubLinkWarning =>
      'Wer diesen Code scannt, bekommt Zugriff auf dein Konto. Nur auf eigenen Geräten verwenden.';

  @override
  String get hubRecoveryTitle => 'Wiederherstellungsschlüssel';

  @override
  String get hubRecoveryText =>
      'Schreib diesen Schlüssel auf oder drucke ihn aus und bewahre ihn sicher auf. Er wird nur jetzt angezeigt.';

  @override
  String get hubCopy => 'Kopieren';

  @override
  String get hubRecoveryDone => 'Notiert';

  @override
  String get hubSetupCode => 'Einrichtungscode';

  @override
  String get hubInviteCode => 'Einladungscode';

  @override
  String get hubRecoveryKey => 'Wiederherstellungsschlüssel';

  @override
  String get hubServer => 'Adresse des Servers';

  @override
  String get hubHandle => 'Kontoname';

  @override
  String get hubHandleHint =>
      'Kleinbuchstaben, Ziffern, Punkt oder Bindestrich';

  @override
  String get hubPrivacyNote =>
      'Die App verbindet sich nur mit dieser Adresse. Inhalte werden auf dem Gerät verschlüsselt; der Server kann sie nicht lesen.';

  @override
  String get hubJoinTitle => 'Familie beitreten';

  @override
  String hubJoinFamily(String name) {
    return '$name beitreten';
  }

  @override
  String get hubJoin => 'Beitreten';

  @override
  String get hubJoined => 'Mit dem Familienserver verbunden';

  @override
  String get aiTitle => 'KI (optional)';

  @override
  String get aiEnable => 'KI über den Familienserver';

  @override
  String get aiEnableHint => 'Z. B. Aufgaben fair verteilen. Standard: aus';

  @override
  String get aiConsentTitle => 'KI einschalten?';

  @override
  String get aiConsentText =>
      'Für KI-Vorschläge geht die Anfrage (Aufgaben, Aufwand, Personen nur als Kürzel) im Klartext an euren Familienserver und wird dort nicht gespeichert. Du entscheidest jedes Mal, ob du einen Vorschlag übernimmst.';

  @override
  String get aiConsentAccept => 'Einschalten';

  @override
  String get aiError =>
      'Die KI hat gerade keinen brauchbaren Vorschlag geliefert.';

  @override
  String get aiSuggestionHint =>
      'Vorschlag der KI — erst nach „Übernehmen“ ändert sich etwas.';

  @override
  String get hubErrorInsecure =>
      'Der Familienserver muss über HTTPS erreichbar sein.';

  @override
  String laundryWashing(int minutes) {
    return 'Wäscht noch $minutes min';
  }

  @override
  String get laundryReadyToHang => 'Fertig – aufhängen';

  @override
  String get laundryDrying => 'Trocknet';

  @override
  String get laundryReadyToPutAway => 'Trocken – wegräumen';

  @override
  String get laundryDone => 'Weggeräumt';

  @override
  String get laundryEmpty => 'Keine Wäsche unterwegs';

  @override
  String get laundryEmptyHint =>
      'Starte einen Waschgang — die App erinnert, wenn er fertig ist, und zeigt, wer aufhängt.';

  @override
  String get laundryPrograms => 'Waschprogramme';

  @override
  String get laundryStart => 'Waschgang starten';

  @override
  String get laundryStartTitle => 'Welches Programm?';

  @override
  String get laundryDoneToday => 'Heute weggeräumt';

  @override
  String get laundryHang => 'Aufhängen';

  @override
  String get laundryPutAway => 'Wegräumen';

  @override
  String get laundryWho => 'Wer kümmert sich?';

  @override
  String laundryDeleted(String name) {
    return '„$name“ gelöscht';
  }

  @override
  String get laundryHangLine => 'Aufgehängt (Wäscheständer)';

  @override
  String get laundryDryer => 'In den Trockner';

  @override
  String laundryMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String laundryUpdated(String name) {
    return '„$name“ weiter';
  }

  @override
  String laundryStarted(String time) {
    return 'Gestartet — fertig gegen $time';
  }

  @override
  String get laundryProgramAdd => 'Programm hinzufügen';

  @override
  String get laundryProgramMinutes => 'Dauer in Minuten';

  @override
  String get progQuick => 'Kurzprogramm';

  @override
  String get progColors => 'Buntwäsche 40°';

  @override
  String get progWhites => 'Weißwäsche 60°';

  @override
  String get progDelicate => 'Feinwäsche';

  @override
  String get progTowels => 'Handtücher & Bettwäsche';

  @override
  String get progDryer => 'Trockner';

  @override
  String get progCustom => 'Eigenes Programm';

  @override
  String todayMorning(String name) {
    return 'Guten Morgen, $name';
  }

  @override
  String todayDay(String name) {
    return 'Hallo, $name';
  }

  @override
  String todayEvening(String name) {
    return 'Guten Abend, $name';
  }

  @override
  String get todayChores => 'Heute dran';

  @override
  String get todayAll => 'Alle';

  @override
  String get todayNothingDue => 'Nichts Dringendes — genießt den Tag.';

  @override
  String get reminderChannel => 'Haushalt';

  @override
  String reminderChoresTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heute dran: $count Aufgaben',
      one: 'Heute dran: 1 Aufgabe',
    );
    return '$_temp0';
  }

  @override
  String get reminderWasteTitle => 'Morgen ist Abholung';

  @override
  String get reminderLaundryWashed => 'Wäsche ist fertig – aufhängen';

  @override
  String get reminderLaundryDry => 'Wäsche ist trocken – wegräumen';

  @override
  String get widgetOverdue => 'überfällig';

  @override
  String get widgetTomorrow => 'Morgen';

  @override
  String get widgetLaundryWashingUntil => 'Wäscht bis %s';

  @override
  String get widgetLaundryDryingUntil => 'Trocknet bis %s';
}
