// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get backupTitle => 'Backup';

  @override
  String get backupIntro =>
      'All lists, chores, recipes and settings, encrypted in one file — for a new phone or just in case. It cannot be read without the password.';

  @override
  String get backupCreate => 'Back up';

  @override
  String get backupRestore => 'Restore';

  @override
  String get backupCreated => 'Backup created';

  @override
  String get backupFailed => 'Sorry, that did not work.';

  @override
  String get backupPassphrase => 'Password';

  @override
  String get backupPassphraseCreateHint =>
      'Choose a password for the backup. It cannot be restored without it — keep it safe!';

  @override
  String get backupPassphraseRestoreHint => 'Backup password';

  @override
  String get backupPassphraseRepeat => 'Repeat password';

  @override
  String get backupPassphraseMismatch => 'Passwords do not match';

  @override
  String get backupPassphraseTooShort => 'At least 8 characters';

  @override
  String get backupPick => 'Choose backup';

  @override
  String get backupReplace => 'Replace';

  @override
  String get backupRestoreConfirmTitle => 'Replace all data?';

  @override
  String get backupRestoreConfirmText =>
      'Shopping list, chores, recipes and settings on this device will be replaced by the backup. If you share your household, the devices sync again afterwards — newer changes from the others are kept.';

  @override
  String backupRestored(String date) {
    return 'Backup from $date restored';
  }

  @override
  String get backupShareSubject => 'Household backup';

  @override
  String get backupTooNew =>
      'This backup is from a newer app version. Please update the app.';

  @override
  String get backupUnsupported => 'Backups are not available here.';

  @override
  String get backupWrongApp => 'This is not a Household backup.';

  @override
  String get backupContinue => 'Continue';

  @override
  String get onboardingRestore => 'I have a backup';

  @override
  String get backupTooOld =>
      'This backup is from the preview version (with kitchen and shopping) and can no longer be restored.';

  @override
  String get areaGeneral => 'Whole home';

  @override
  String get areaKitchen => 'Kitchen';

  @override
  String get areaBath => 'Bathroom';

  @override
  String get areaLiving => 'Living room';

  @override
  String get areaBedroom => 'Bedroom';

  @override
  String get areaLaundry => 'Laundry';

  @override
  String get areaOutside => 'Outside';

  @override
  String get tplVacuum => 'Vacuum';

  @override
  String get tplMop => 'Mop the floor';

  @override
  String get tplDust => 'Dusting';

  @override
  String get tplTrash => 'Empty the bins';

  @override
  String get tplDishwasher => 'Unload dishwasher';

  @override
  String get tplFridge => 'Clean the fridge';

  @override
  String get tplStove => 'Clean stove & oven';

  @override
  String get tplBathroom => 'Clean the bathroom';

  @override
  String get tplTowels => 'Change towels';

  @override
  String get tplDrain => 'Clean the drain';

  @override
  String get tplBedding => 'Change bedding';

  @override
  String get tplLaundry => 'Do the laundry';

  @override
  String get tplPlants => 'Water the plants';

  @override
  String get tplGlass => 'Take out glass';

  @override
  String get tplWindows => 'Clean windows';

  @override
  String get wasteResidual => 'General waste';

  @override
  String get wasteOrganic => 'Organic';

  @override
  String get wastePaper => 'Paper';

  @override
  String get wastePackaging => 'Packaging';

  @override
  String get wasteGlass => 'Glass';

  @override
  String get wasteOther => 'Other';

  @override
  String get tplIroning => 'Ironing';

  @override
  String get tplLaundryFold => 'Fold laundry';

  @override
  String get choreAdd => 'Chore';

  @override
  String get choreEdit => 'Edit chore';

  @override
  String get choreAll => 'All';

  @override
  String get choreMine => 'Mine';

  @override
  String get choreAnyone => 'Whoever has time';

  @override
  String get choreArea => 'Area';

  @override
  String choreCompleted(String name) {
    return '“$name” done — thanks!';
  }

  @override
  String choreDeleted(String name) {
    return '“$name” deleted';
  }

  @override
  String get choreDone => 'Done';

  @override
  String choreDoneBy(String name) {
    return '$name did it';
  }

  @override
  String get choreDoneByMe => 'I did it';

  @override
  String get choreDoneTodayAlready => 'Already done today';

  @override
  String choreDueIn(int count) {
    return 'in $count days';
  }

  @override
  String choreDueSince(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'due for $count days',
      one: 'due since yesterday',
    );
    return '$_temp0';
  }

  @override
  String get choreDueToday => 'due today';

  @override
  String get choreDueTomorrow => 'tomorrow';

  @override
  String get choreEffort => 'Effort';

  @override
  String choreEffortMinutes(int count) {
    return '~$count min';
  }

  @override
  String get choreEmptyTitle => 'Nothing to do';

  @override
  String get choreEmptyMessage =>
      'Add chores — e.g. vacuum every 7 days. The app shows when it’s due again.';

  @override
  String choreEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'every $count days',
      one: 'daily',
    );
    return '$_temp0';
  }

  @override
  String get choreFloatingHint =>
      'Counted from the last time it was done — doing it later moves the next date.';

  @override
  String get choreHistory => 'Recently done';

  @override
  String get choreName => 'What needs doing?';

  @override
  String get choreNameHint => 'e.g. clean the bathroom';

  @override
  String get choreNoDate => 'No date';

  @override
  String get choreRemind => 'In the daily summary';

  @override
  String get choreRemindHint =>
      'One bundled reminder per day — no constant pings.';

  @override
  String get choreRepeat => 'Repeat';

  @override
  String get choreRepeatFloating => 'Regularly';

  @override
  String get choreRepeatWeekly => 'Weekdays';

  @override
  String get choreRepeatOnce => 'Once';

  @override
  String get choreRotating => 'Taking turns';

  @override
  String get choreRotatingHint =>
      'After each completion it’s the next person’s turn (paused people are skipped).';

  @override
  String get choreSectionDue => 'Due now';

  @override
  String get choreSectionSoon => 'This week';

  @override
  String get choreSectionLater => 'Later';

  @override
  String get choreSnooze => 'Not today';

  @override
  String get choreWho => 'Who?';

  @override
  String get fairnessTitle => 'Who did what';

  @override
  String get fairnessWeek => '7 days';

  @override
  String get fairnessMonth => '30 days';

  @override
  String get fairnessIntro =>
      'Effort in minutes — for balance, not competition.';

  @override
  String get fairnessEmpty => 'Nothing done in this period yet.';

  @override
  String fairnessMinutes(int count) {
    return '$count min';
  }

  @override
  String get fairnessRecent => 'Recently';

  @override
  String get wasteTitle => 'Bin collection';

  @override
  String get wasteAdd => 'Add dates';

  @override
  String get wasteImport => 'Import waste calendar (.ics)';

  @override
  String wasteImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dates added',
      one: '1 date added',
      zero: 'No new dates',
    );
    return '$_temp0';
  }

  @override
  String get wasteEmptyTitle => 'No collection dates yet';

  @override
  String get wasteEmptyMessage =>
      'Download your city’s waste calendar as .ics and import it — or enter the rhythm yourself. You’ll be reminded the evening before.';

  @override
  String get wasteFirstDate => 'Next collection';

  @override
  String get wasteRepeat => 'Rhythm';

  @override
  String get wasteOnce => 'Once';

  @override
  String get wasteWeekly => 'Weekly';

  @override
  String get wasteBiweekly => 'Every 2 weeks';

  @override
  String get wasteFourWeekly => 'Every 4 weeks';

  @override
  String get wasteToday => 'Collected today';

  @override
  String get wasteTomorrow => 'Put out for tomorrow morning';

  @override
  String get wasteNobody => 'Whoever has time';

  @override
  String wasteAssign(String name) {
    return '$name puts it out';
  }

  @override
  String get wasteDeleteFuture => 'Delete all future dates';

  @override
  String get fairSplit => 'Split fairly';

  @override
  String get fairSplitAi => 'Suggest with AI';

  @override
  String get fairSplitNothing => 'No recurring chores to split.';

  @override
  String get fairSplitApplied => 'Assignments applied';

  @override
  String get fairSplitApply => 'Apply';

  @override
  String get appTitle => 'Haushalt';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonNext => 'Next';

  @override
  String get commonRename => 'Rename';

  @override
  String get commonSave => 'Save';

  @override
  String get commonUndo => 'Undo';

  @override
  String get tabToday => 'Today';

  @override
  String get tabChores => 'Chores';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonUnderstood => 'Got it';

  @override
  String get keyUnavailableTitle => 'Data not readable right now';

  @override
  String get keyUnavailableText =>
      'The key for your encrypted data is not available right now. Your data is safe — try again in a moment or restart your device.';

  @override
  String get unreadableTitle => 'Old data could not be read';

  @override
  String get unreadableText =>
      'Your previous data could no longer be decrypted on this device and was set aside. If you share your household with other devices, the shared lists come back with the next sync.';

  @override
  String get tabLaundry => 'Laundry';

  @override
  String get tabWaste => 'Bins';

  @override
  String get householdTitle => 'Family & settings';

  @override
  String get householdPeople => 'People';

  @override
  String memberMe(String name) {
    return '$name (me)';
  }

  @override
  String get memberAdd => 'Add person';

  @override
  String get memberAddHint => 'Even without their own phone, e.g. kids';

  @override
  String get memberPaused => 'Paused (e.g. holiday)';

  @override
  String get memberPausedHint => 'Skipped when taking turns';

  @override
  String get memberRemove => 'Remove from household';

  @override
  String get householdSharing => 'Without a server: share over Wi-Fi';

  @override
  String get householdSharingIntro =>
      'No account, no server: devices on the same Wi-Fi sync directly and encrypted while the app is open.';

  @override
  String get householdLeave => 'Leave household';

  @override
  String get householdLeaveHint => 'Data stays on this device, sharing stops';

  @override
  String get householdLeaveConfirm =>
      'This device will stop syncing with the others. Your entries stay here as your own copy.';

  @override
  String get householdReminders => 'Reminders';

  @override
  String get remindersEnabled => 'Reminders';

  @override
  String get remindersHint =>
      'One daily summary and bins the evening before — nothing else.';

  @override
  String get remindersDenied =>
      'Notifications are turned off in system settings.';

  @override
  String get remindersSummary => 'Daily summary';

  @override
  String get remindersWaste => 'Bin reminder (evening before)';

  @override
  String get householdAbout => 'About';

  @override
  String get householdPrivacy =>
      'All data stays on your devices. No account needed, no ads, no analytics. Data is only shared when you turn it on: directly over Wi-Fi or end-to-end encrypted through your own family server.';

  @override
  String get shareInviteTitle => 'Add a device';

  @override
  String get shareInviteSubtitle => 'Show QR code';

  @override
  String get shareInviteIntro =>
      'Open the app on the other phone, choose “Scan QR code” and point it here. Both devices need to be on the same Wi-Fi.';

  @override
  String get shareNoWifi =>
      'No Wi-Fi found. Connect both devices to the same Wi-Fi.';

  @override
  String get shareWaiting => 'Waiting for the other device …';

  @override
  String shareJoined(String name) {
    return '$name has joined!';
  }

  @override
  String get shareSameWifi => 'Same Wi-Fi, app open on both devices';

  @override
  String get shareSecurityNote =>
      'The code contains your household key. Only show it to people who belong to your household.';

  @override
  String get scanTitle => 'Scan QR code';

  @override
  String get scanSubtitle => 'Join a household or sync directly';

  @override
  String get scanHint => 'On the other device: Household → Add a device';

  @override
  String joinTitle(String name) {
    return 'Join $name’s household';
  }

  @override
  String get joinKeepQuestion =>
      'This device already has entries. Should they be added to the shared household?';

  @override
  String get joinKeepMine => 'Bring them along';

  @override
  String get joinDiscardMine => 'Discard';

  @override
  String get joinConnecting => 'Connecting …';

  @override
  String joinSuccess(String name) {
    return 'Connected with $name';
  }

  @override
  String get joinSavedNotReached =>
      'Joined. The other device couldn’t be reached right now — syncing starts once both are on the same Wi-Fi.';

  @override
  String get syncOff => 'Not shared yet';

  @override
  String get syncSearching => 'Looking for devices on Wi-Fi …';

  @override
  String syncNearby(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices connected',
      one: '1 device connected',
    );
    return '$_temp0';
  }

  @override
  String get syncNever => 'Never synced';

  @override
  String syncLast(String time) {
    return 'Last synced: $time';
  }

  @override
  String get syncNow => 'Sync now';

  @override
  String syncDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes received',
      one: '1 change received',
      zero: 'Everything up to date',
    );
    return '$_temp0';
  }

  @override
  String get syncDevice => 'Device';

  @override
  String get syncLive => 'Live with other devices';

  @override
  String get onboardingWelcome => 'Welcome home';

  @override
  String get onboardingIntro =>
      'Chores, bin collection and laundry — shared fairly in the family, no account, everything stays with you.';

  @override
  String get onboardingName => 'What’s your name?';

  @override
  String get onboardingStart => 'Set up a new household';

  @override
  String get onboardingJoin => 'Join an existing household';

  @override
  String get onboardingJoinHint =>
      'Someone in your family already uses the app? Scan the QR code on their device (family server or Wi-Fi).';

  @override
  String get onboardingChores => 'What needs doing at your place?';

  @override
  String get onboardingChoresHint =>
      'Tap what fits. Intervals can be changed later.';

  @override
  String get onboardingFinish => 'Let’s go';

  @override
  String get onboardingPeople => 'Who is part of it?';

  @override
  String get onboardingPeopleHint =>
      'Add the people you share chores with — kids without a phone too.';

  @override
  String get onboardingPeopleMore =>
      'With a family server, profiles from the other Mai apps join automatically.';

  @override
  String get profileKind => 'Type';

  @override
  String get profileAdult => 'Adult';

  @override
  String get profileChild => 'Child';

  @override
  String get profilePet => 'Pet';

  @override
  String get hubTitle => 'Family server';

  @override
  String get hubConnect => 'Connect to family server';

  @override
  String hubConnectedTo(String server) {
    return 'Connected to $server';
  }

  @override
  String get hubIntroShort =>
      'Optional: share with the whole family through your own server';

  @override
  String get hubIntro =>
      'With your own family server (Mai Hub) you share chores, bin collection and laundry with every family member — even on the go. Everything is encrypted on the device; the server only sees unreadable data. Without a server the app works just the same, on this device or over Wi-Fi.';

  @override
  String get hubStatusError => 'Family server unreachable';

  @override
  String get hubStatusConnected => 'Synced with the family server';

  @override
  String get hubSyncing => 'Syncing …';

  @override
  String get hubWaiting => 'Waiting for a family member to grant access';

  @override
  String get hubWaitingHint =>
      'As soon as someone in the family opens the app, the keys are shared with you. Until then your data stays on this device.';

  @override
  String get hubErrorUnreachable =>
      'Server unreachable. Check the address and your connection.';

  @override
  String get hubErrorIncompatible =>
      'No compatible Mai Hub runs at this address.';

  @override
  String get hubErrorHandle => 'This account name is invalid or already taken.';

  @override
  String get hubErrorCode => 'The code is wrong or has expired.';

  @override
  String get hubErrorFingerprint =>
      'Joined, but the safety code did not match. Please compare it in person.';

  @override
  String get hubErrorIdentity =>
      'A family member’s key has changed. Compare the safety code before you keep sharing.';

  @override
  String get hubErrorRecovery =>
      'Recovery failed. Check the account name and key.';

  @override
  String get hubErrorLink =>
      'The pairing code has expired or was already used.';

  @override
  String get hubErrorServer => 'The family server reported an error.';

  @override
  String get hubScanInvite => 'Scan invitation';

  @override
  String get hubScanInviteHint =>
      'QR code from a family member or one of your devices';

  @override
  String get hubScanJoinHint => 'Join another family or pair a device';

  @override
  String get hubSetupNew => 'Set up a new server';

  @override
  String get hubSetupNewHint =>
      'You are the first person on your server (code from the server log)';

  @override
  String get hubEnterCode => 'Enter invitation code';

  @override
  String get hubEnterCodeHint =>
      'Instead of a QR code: address and code by hand';

  @override
  String get hubRecover => 'Recover account';

  @override
  String get hubRecoverHint => 'Lost all devices? Use your recovery key';

  @override
  String get hubFamily => 'Family';

  @override
  String get hubInvite => 'Invite a family member';

  @override
  String get hubInviteHint => 'QR code to scan on the other phone';

  @override
  String get hubLinkDevice => 'Pair another device';

  @override
  String get hubLinkDeviceHint =>
      'Connect your tablet or another Mai app to your account';

  @override
  String get hubSafety => 'Security';

  @override
  String get hubFingerprint => 'Your safety code';

  @override
  String get hubRecoveryCreate => 'Create recovery key';

  @override
  String get hubRecoveryCreateHint =>
      'Without it, shared data is lost if you lose all devices';

  @override
  String get hubDisconnect => 'Disconnect';

  @override
  String get hubDisconnectHint => 'Data stays on this device';

  @override
  String get hubDisconnectConfirm =>
      'This device stops syncing with the family server. Your data stays here; everyone else keeps theirs.';

  @override
  String get hubFamilyName => 'Family name';

  @override
  String get hubFamilyNameHint => 'e.g. The Examples';

  @override
  String get hubInviteShow =>
      'Have the new family member scan this code in the Household app (Family & settings → Family server → Scan invitation). Valid for 3 days, single use.';

  @override
  String hubInviteFingerprint(String code) {
    return 'Safety code to compare: $code';
  }

  @override
  String get hubLinkShow =>
      'Scan this code on the other device or in the other Mai app. Valid for 10 minutes.';

  @override
  String get hubLinkWarning =>
      'Whoever scans this code gets access to your account. Only use it on your own devices.';

  @override
  String get hubRecoveryTitle => 'Recovery key';

  @override
  String get hubRecoveryText =>
      'Write this key down or print it and keep it safe. It is only shown now.';

  @override
  String get hubCopy => 'Copy';

  @override
  String get hubRecoveryDone => 'Saved it';

  @override
  String get hubSetupCode => 'Setup code';

  @override
  String get hubInviteCode => 'Invitation code';

  @override
  String get hubRecoveryKey => 'Recovery key';

  @override
  String get hubServer => 'Server address';

  @override
  String get hubHandle => 'Account name';

  @override
  String get hubHandleHint => 'Lowercase letters, digits, dot or dash';

  @override
  String get hubPrivacyNote =>
      'The app only connects to this address. Content is encrypted on the device; the server cannot read it.';

  @override
  String get hubJoinTitle => 'Join family';

  @override
  String hubJoinFamily(String name) {
    return 'Join $name';
  }

  @override
  String get hubJoin => 'Join';

  @override
  String get hubJoined => 'Connected to the family server';

  @override
  String get aiTitle => 'AI (optional)';

  @override
  String get aiEnable => 'AI via the family server';

  @override
  String get aiEnableHint => 'E.g. split chores fairly. Default: off';

  @override
  String get aiConsentTitle => 'Turn on AI?';

  @override
  String get aiConsentText =>
      'For AI suggestions the request (chores, effort, people only as short codes) is sent in plain text to your family server and is not stored there. You decide each time whether to apply a suggestion.';

  @override
  String get aiConsentAccept => 'Turn on';

  @override
  String get aiError => 'The AI did not return a usable suggestion right now.';

  @override
  String get aiSuggestionHint =>
      'AI suggestion — nothing changes until you tap “Apply”.';

  @override
  String get hubErrorInsecure =>
      'The family server must be reachable over HTTPS.';

  @override
  String laundryWashing(int minutes) {
    return 'Washing, $minutes min left';
  }

  @override
  String get laundryReadyToHang => 'Done – hang it up';

  @override
  String get laundryDrying => 'Drying';

  @override
  String get laundryReadyToPutAway => 'Dry – put it away';

  @override
  String get laundryDone => 'Put away';

  @override
  String get laundryEmpty => 'No laundry in progress';

  @override
  String get laundryEmptyHint =>
      'Start a load — the app reminds you when it is done and shows who hangs it up.';

  @override
  String get laundryPrograms => 'Wash programs';

  @override
  String get laundryStart => 'Start a load';

  @override
  String get laundryStartTitle => 'Which program?';

  @override
  String get laundryDoneToday => 'Put away today';

  @override
  String get laundryHang => 'Hang up';

  @override
  String get laundryPutAway => 'Put away';

  @override
  String get laundryWho => 'Who takes care of it?';

  @override
  String laundryDeleted(String name) {
    return '“$name” deleted';
  }

  @override
  String get laundryHangLine => 'Hung up (drying rack)';

  @override
  String get laundryDryer => 'Into the dryer';

  @override
  String laundryMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String laundryUpdated(String name) {
    return '“$name” moved on';
  }

  @override
  String laundryStarted(String time) {
    return 'Started — done around $time';
  }

  @override
  String get laundryProgramAdd => 'Add program';

  @override
  String get laundryProgramMinutes => 'Duration in minutes';

  @override
  String get progQuick => 'Quick wash';

  @override
  String get progColors => 'Colors 40°';

  @override
  String get progWhites => 'Whites 60°';

  @override
  String get progDelicate => 'Delicates';

  @override
  String get progTowels => 'Towels & bedding';

  @override
  String get progDryer => 'Dryer';

  @override
  String get progCustom => 'Custom program';

  @override
  String todayMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String todayDay(String name) {
    return 'Hi, $name';
  }

  @override
  String todayEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String get todayChores => 'Due today';

  @override
  String get todayAll => 'All';

  @override
  String get todayNothingDue => 'Nothing urgent — enjoy your day.';

  @override
  String get reminderChannel => 'Household';

  @override
  String reminderChoresTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due today: $count chores',
      one: 'Due today: 1 chore',
    );
    return '$_temp0';
  }

  @override
  String get reminderWasteTitle => 'Bin collection tomorrow';

  @override
  String get reminderLaundryWashed => 'Laundry is done – hang it up';

  @override
  String get reminderLaundryDry => 'Laundry is dry – put it away';

  @override
  String get widgetOverdue => 'overdue';

  @override
  String get widgetTomorrow => 'Tomorrow';

  @override
  String get widgetLaundryWashingUntil => 'Washing until %s';

  @override
  String get widgetLaundryDryingUntil => 'Drying until %s';
}
