import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mai_household/app/services.dart';
import 'package:mai_household/data/app_database.dart';
import 'package:mai_household/data/data_context.dart';
import 'package:mai_household/l10n/l10n.dart';
import 'package:mai_household/main.dart';

Future<AppServices> _services() async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final ctx = DataContext(AppDatabase(NativeDatabase.memory()));
  await ctx.load();
  return AppServices(ctx);
}

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Tippt (nach Scrollen in Sicht) und lässt echte DB-Arbeit laufen.
Future<void> _tap(WidgetTester tester, Finder f) async {
  if (f.evaluate().isEmpty) {
    // Lazy gebaute Listen: erst dorthin scrollen.
    await tester.scrollUntilVisible(
      f,
      200,
      scrollable: find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .hitTestable()
          .first,
    );
  }
  await tester.ensureVisible(f);
  await tester.pump();
  await tester.runAsync(() async {
    await tester.tap(f);
    await Future<void>.delayed(const Duration(milliseconds: 300));
  });
  await _settle(tester);
}

/// DB-Abfrage im Test: abwechselnd echte Zeit (I/O) und Frames, bis fertig
/// (drift-Streams der UI laufen in der Fake-Zeit und halten die Sperre).
Future<T> _query<T>(WidgetTester tester, Future<T> Function() fn) async {
  var done = false;
  late T result;
  fn().then((v) {
    result = v;
    done = true;
  });
  for (var i = 0; i < 100 && !done; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 10));
  }
  expect(done, isTrue, reason: 'Abfrage hängt');
  return result;
}

Future<void> _hideSnack(WidgetTester tester) async {
  tester
      .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
      .removeCurrentSnackBar();
  await _settle(tester);
}

Future<void> _back(WidgetTester tester) async {
  final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
  nav.pop();
  await _settle(tester);
}

void main() {
  setUp(() => AppLocale.update(AppLocale.german));

  testWidgets('Einrichten, Aufgaben, Wäsche, Müll, Familie', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    final services = await tester.runAsync(_services);
    await tester.pumpWidget(
      HouseholdApp(services: services!, onboarded: false),
    );
    await _settle(tester);

    // Schritt 1: Name
    expect(find.text('Willkommen zu Hause').hitTestable(), findsWidgets);
    await tester.enterText(find.byType(TextField), 'Lena');
    await tester.pump();
    await tester.tap(find.text('Neuen Haushalt einrichten'));
    await _settle(tester);
    // Schritt 2: Wer gehört dazu?
    expect(find.text('Wer gehört dazu?').hitTestable(), findsWidgets);
    await tester.enterText(find.byType(TextField).hitTestable().first, 'Tom');
    await tester.tap(find.byTooltip('Hinzufügen'));
    await _settle(tester);
    await tester.tap(find.text('Erwachsen'));
    await _settle(tester);
    expect(find.text('Tom').hitTestable(), findsWidgets);
    await tester.tap(find.text('Weiter').hitTestable());
    await _settle(tester);
    // Schritt 3: Aufgaben
    expect(find.text('Was fällt bei euch an?').hitTestable(), findsWidgets);
    await _tap(tester, find.text('Los geht’s'));

    // Heute
    expect(find.textContaining('Lena'), findsWidgets);
    final members = await _query(tester, services.household.members);
    expect(members.map((m) => m.name), ['Lena', 'Tom']);

    // Aufgaben: „Für wen?“ und erledigen
    await tester.tap(find.text('Aufgaben').last);
    await _settle(tester);
    expect(find.text('Staubsaugen'), findsWidgets);
    expect(find.text('Tom').hitTestable(), findsWidgets);
    await _tap(tester, find.byTooltip('Erledigt').first);
    expect(find.textContaining('danke'), findsOneWidget);

    // Neue Aufgabe
    await _hideSnack(tester);
    await tester.tap(find.text('Aufgabe').hitTestable().last);
    await _settle(tester);
    await tester.enterText(find.byType(TextField).first, 'Keller aufräumen');
    await _tap(tester, find.text('Speichern'));
    expect(find.text('Keller aufräumen').hitTestable(), findsWidgets);

    // Ausgleich: fair verteilen (ohne KI) und übernehmen
    await tester.tap(find.byTooltip('Wer hat was gemacht'));
    await _settle(tester);
    expect(find.text('Lena'), findsWidgets);
    expect(find.text('Mit KI vorschlagen'), findsNothing);
    await _tap(tester, find.text('Fair verteilen'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await _settle(tester);
    await _tap(tester, find.text('Übernehmen'));
    final chores = await _query(tester, services.chores.chores);
    final assigned = chores.where((c) => c.assigneeId != null).map((c) => c.assigneeId);
    expect(assigned.toSet(), members.map((m) => m.id).toSet());
    await _back(tester);
    await _settle(tester);

    // Wäsche starten
    await tester.tap(find.text('Wäsche').last);
    await _settle(tester);
    expect(find.text('Keine Wäsche unterwegs').hitTestable(), findsWidgets);
    await _tap(tester, find.text('Waschgang starten').hitTestable().last);
    await _tap(tester, find.text('Buntwäsche 40°'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await _settle(tester);
    final loads = await _query(tester, services.laundry.loads);
    expect(loads.single.label, 'Buntwäsche 40°');
    for (var i = 0; i < 5; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await _settle(tester);
    }
    expect(find.textContaining('Wäscht noch').hitTestable(), findsWidgets);

    // Müll
    await _hideSnack(tester);
    await tester.tap(find.text('Müll').last);
    await _settle(tester);
    expect(find.text('Noch keine Abfuhrtermine').hitTestable(), findsWidgets);

    // Familie & Einstellungen
    await tester.tap(find.text('Heute').last);
    await _settle(tester);
    await tester.tap(find.byTooltip('Familie & Einstellungen'));
    await _settle(tester);
    expect(find.text('Lena (ich)').hitTestable(), findsWidgets);
    expect(find.text('Mit Familienserver verbinden').hitTestable(), findsWidgets);
    await tester.tap(find.text('Mit Familienserver verbinden'));
    await _settle(tester);
    expect(find.text('Neuen Server einrichten').hitTestable(), findsWidgets);
    expect(find.text('Einladung scannen').hitTestable(), findsWidgets);
    await _back(tester);
    await _settle(tester);
    await _back(tester);
    await _settle(tester);

    await tester.runAsync(() async {
      await tester.pumpWidget(const SizedBox());
      await services.dispose();
    });
    await tester.pump(const Duration(seconds: 5));
  });
}
