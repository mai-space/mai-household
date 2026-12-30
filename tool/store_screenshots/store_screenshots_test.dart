// Erzeugt die Play-Store-Screenshots unter store/android/screenshots/.
//
// Nicht Teil von `flutter test` (liegt außerhalb von test/). Aufruf:
//   flutter test tool/store_screenshots/store_screenshots_test.dart
//
// Gerendert werden die echten Bildschirme der App mit frei erfundenen
// Beispieldaten (Familie „Lena“, „Tom“, „Mia“, Hund „Bruno“) in einer
// In-Memory-Datenbank — keine echten Nutzerdaten, kein Gerät nötig.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mai_household/app/services.dart';
import 'package:mai_household/data/app_database.dart';
import 'package:mai_household/data/data_context.dart';
import 'package:mai_household/data/seed.dart';
import 'package:mai_household/domain/chores/schedule.dart';
import 'package:mai_household/domain/chores/templates.dart';
import 'package:mai_household/domain/laundry/laundry.dart';
import 'package:mai_household/domain/waste/waste.dart';
import 'package:mai_household/l10n/l10n.dart';
import 'package:mai_household/main.dart';

/// Zielgröße der Bilder (Hochformat, 9:16 — erfüllt die Play-Vorgaben).
const _physical = Size(1080, 1920);
const _dpr = 2.625;

final _root = GlobalKey();

/// Roboto und Material Icons aus dem Flutter-SDK laden (Tests rendern
/// sonst nur Platzhalter-Kästchen).
Future<void> _loadFonts() async {
  var dir = File(Platform.resolvedExecutable).parent;
  while (!Directory('${dir.path}/bin/cache/artifacts/material_fonts')
          .existsSync() &&
      dir.parent.path != dir.path) {
    dir = dir.parent;
  }
  final fonts = Directory('${dir.path}/bin/cache/artifacts/material_fonts');
  final roboto = FontLoader('Roboto');
  for (final f in fonts.listSync().whereType<File>()) {
    final name = f.uri.pathSegments.last;
    if (name.startsWith('Roboto-') && name.endsWith('.ttf')) {
      roboto.addFont(_bytes(f));
    }
  }
  await roboto.load();
  await (FontLoader('MaterialIcons')
        ..addFont(_bytes(File('${fonts.path}/MaterialIcons-Regular.otf'))))
      .load();
}

Future<ByteData> _bytes(File f) async =>
    ByteData.sublistView(await f.readAsBytes());

class _Sample {
  const _Sample(this.de);
  final bool de;
  String t(String german, String english) => de ? german : english;
}

/// Beispielfamilie (frei erfunden).
Future<AppServices> _seed(Locale locale) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final x = _Sample(locale == AppLocale.german);
  final ctx = DataContext(AppDatabase(NativeDatabase.memory()));
  await ctx.load();
  final s = AppServices(ctx);
  await seedBuiltins(ctx);
  await s.household.setMyName('Lena');
  final me = ctx.memberId;
  final tom = await s.household.add('Tom');
  final mia = await s.household.add('Mia', kind: 'child');
  await s.household.add('Bruno', kind: 'pet');

  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  DateTime ago(int days) => today.subtract(Duration(days: days));

  // Aufgaben
  Future<String> chore(
    String de,
    String en,
    BuiltinArea area,
    int interval,
    int doneDaysAgo, {
    Assignment assignment = Assignment.none,
    String? assignee,
    int effort = 15,
  }) => s.chores.addChore(
    name: x.t(de, en),
    areaId: area.id,
    intervalDays: interval,
    lastDoneAt: ago(doneDaysAgo),
    assignment: assignment,
    assigneeId: assignee,
    effortMinutes: effort,
  );
  await chore('Staubsaugen', 'Vacuum', BuiltinArea.general, 7, 7,
      assignment: Assignment.rotating, assignee: me, effort: 30);
  await chore('Pflanzen gießen', 'Water the plants', BuiltinArea.living, 3, 3,
      assignment: Assignment.member, assignee: mia, effort: 5);
  await chore('Bad putzen', 'Clean the bathroom', BuiltinArea.bath, 7, 6,
      assignment: Assignment.member, assignee: tom, effort: 45);
  await chore('Mit Bruno raus', 'Walk Bruno', BuiltinArea.outside, 2, 2,
      assignment: Assignment.rotating, assignee: tom, effort: 20);
  await chore('Bettwäsche wechseln', 'Change the bedding',
      BuiltinArea.bedroom, 14, 10, effort: 20);
  await chore('Boden wischen', 'Mop the floor', BuiltinArea.general, 14, 9,
      effort: 30);
  await chore('Kühlschrank auswischen', 'Wipe out the fridge',
      BuiltinArea.kitchen, 30, 12, effort: 20);
  await chore('Fenster putzen', 'Clean the windows', BuiltinArea.living, 60,
      20, effort: 60);

  // Verlauf für „Wer hat was gemacht“
  final all = await s.chores.chores();
  Chore byName(String de, String en) =>
      all.firstWhere((c) => c.name == x.t(de, en));
  for (final (c, who, days) in [
    (byName('Bad putzen', 'Clean the bathroom'), tom, 6),
    (byName('Staubsaugen', 'Vacuum'), me, 7),
    (byName('Mit Bruno raus', 'Walk Bruno'), tom, 1),
    (byName('Mit Bruno raus', 'Walk Bruno'), me, 2),
    (byName('Mit Bruno raus', 'Walk Bruno'), tom, 3),
    (byName('Pflanzen gießen', 'Water the plants'), mia, 3),
    (byName('Boden wischen', 'Mop the floor'), me, 5),
    (byName('Kühlschrank auswischen', 'Wipe out the fridge'), me, 4),
  ]) {
    await s.chores.complete(c, memberId: who, at: ago(days));
  }

  // Wäsche: eine Maschine läuft, eine hängt, eine ist fertig zum Aufhängen
  await s.laundry.start(
    label: x.t('Buntwäsche 40°', 'Coloureds 40°'),
    minutes: BuiltinLaundryProgram.colors.minutes,
    assigneeId: tom,
    now: now.subtract(const Duration(minutes: 72)),
  );
  final towels = await s.laundry.start(
    label: x.t('Handtücher 60°', 'Towels 60°'),
    minutes: BuiltinLaundryProgram.towels.minutes,
    assigneeId: me,
    now: now.subtract(const Duration(hours: 5)),
  );
  await s.laundry.hang(towels, now: now.subtract(const Duration(hours: 2)));
  await s.laundry.start(
    label: x.t('Feinwäsche', 'Delicates'),
    minutes: BuiltinLaundryProgram.delicate.minutes,
    assigneeId: mia,
    now: now.subtract(const Duration(minutes: 75)),
  );

  // Müllkalender
  await s.chores.addPickups(WasteType.residual, [
    today.add(const Duration(days: 1)),
    today.add(const Duration(days: 15)),
  ], assigneeId: tom);
  await s.chores.addPickups(WasteType.organic, [
    today.add(const Duration(days: 1)),
    today.add(const Duration(days: 8)),
  ]);
  await s.chores.addPickups(WasteType.packaging, [
    today.add(const Duration(days: 4)),
    today.add(const Duration(days: 18)),
  ], assigneeId: me);
  await s.chores.addPickups(WasteType.paper, [
    today.add(const Duration(days: 11)),
  ], assigneeId: mia);
  await s.chores.addPickups(WasteType.glass, [
    today.add(const Duration(days: 13)),
  ]);

  await ctx.setSetting(SettingKeys.onboarded, '1');
  return s;
}

Future<void> _settle(WidgetTester tester, [int frames = 12]) async {
  for (var i = 0; i < frames; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await tester.tap(f);
  await _settle(tester);
}

Future<void> _back(WidgetTester tester) async {
  tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  await _settle(tester);
}

Future<void> _shot(WidgetTester tester, String path) async {
  await _settle(tester, 6);
  final boundary =
      _root.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: _dpr);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File(path)..createSync(recursive: true);
    file.writeAsBytesSync(png!.buffer.asUint8List());
  });
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting();
    await _loadFonts();
  });

  for (final locale in AppLocale.supported) {
    final lang = locale.languageCode;
    testWidgets('Store-Screenshots $lang', (tester) async {
      debugDisableShadows = false;
      AppLocale.update(locale);
      tester.view.physicalSize = _physical;
      tester.view.devicePixelRatio = _dpr;
      addTearDown(tester.view.reset);
      tester.binding.platformDispatcher.localesTestValue = [locale];
      addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);
      final l10n = lookupAppLocalizations(locale);
      final dir = 'store/android/screenshots/$lang';
      // Alte Bilder (z. B. Einkauf/Küche von früher) nicht liegen lassen.
      final old = Directory(dir);
      if (old.existsSync()) old.deleteSync(recursive: true);

      final services = (await tester.runAsync(() => _seed(locale)))!;
      await tester.pumpWidget(
        RepaintBoundary(
          key: _root,
          child: HouseholdApp(services: services, onboarded: true),
        ),
      );
      await _settle(tester, 20);
      await _shot(tester, '$dir/01_today.png');

      await _tap(tester, find.text(l10n.tabChores).last);
      await _shot(tester, '$dir/02_chores.png');

      await _tap(tester, find.byTooltip(l10n.fairnessTitle));
      await _shot(tester, '$dir/03_fairness.png');
      await _tap(tester, find.text(l10n.fairSplit));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await _settle(tester);
      await _shot(tester, '$dir/04_fair_split.png');
      // Vorschlag schließen (Dialog bzw. Blatt) und zurück.
      await _back(tester);
      await _back(tester);

      await _tap(tester, find.text(l10n.tabLaundry).last);
      await _shot(tester, '$dir/05_laundry.png');

      await _tap(tester, find.text(l10n.tabWaste).last);
      await _shot(tester, '$dir/06_waste.png');

      await _tap(tester, find.text(l10n.tabToday).last);
      await _tap(tester, find.byTooltip(l10n.householdTitle));
      await _shot(tester, '$dir/07_family.png');

      await _tap(tester, find.text(l10n.hubConnect));
      await _shot(tester, '$dir/08_family_server.png');
      await _back(tester);
      await _back(tester);

      await tester.runAsync(() async {
        await tester.pumpWidget(const SizedBox());
        await services.dispose();
      });
      await tester.pump(const Duration(seconds: 5));
      debugDisableShadows = true;
    });
  }
}
