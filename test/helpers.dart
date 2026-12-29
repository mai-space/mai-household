import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:mai_household/data/app_database.dart';
import 'package:mai_household/data/data_context.dart';
import 'package:mai_household/data/repositories/chore_repository.dart';
import 'package:mai_household/data/repositories/household_repository.dart';
import 'package:mai_household/data/seed.dart';

/// Frische In-Memory-Datenbank mit eingebauten Einträgen und eigenem Profil.
Future<DataContext> testContext({String name = 'Lena'}) async {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final db = AppDatabase(NativeDatabase.memory());
  final ctx = DataContext(db);
  await ctx.load();
  await seedBuiltins(ctx);
  await HouseholdRepository(ctx).setMyName(name);
  return ctx;
}

/// Kurzform: Aufgabe anlegen.
Future<String> addChore(DataContext ctx, String name, {int minutes = 15}) =>
    ChoreRepository(
      ctx,
    ).addChore(name: name, areaId: 'area-general', effortMinutes: minutes);

/// Namen aller nicht gelöschten Aufgaben.
Future<Set<String>> choreNames(DataContext ctx) async =>
    (await ChoreRepository(ctx).chores()).map((c) => c.name).toSet();
