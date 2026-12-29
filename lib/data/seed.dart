import 'package:drift/drift.dart';

import '../domain/chores/templates.dart';
import '../domain/laundry/laundry.dart';
import 'app_database.dart';
import 'data_context.dart';

/// Farben für Profile (Reihenfolge der Vergabe).
const memberColors = <int>[
  0xFF2A9D8F,
  0xFFE76F51,
  0xFF6D597A,
  0xFFF4A261,
  0xFF457B9D,
  0xFFB5838D,
  0xFF588157,
  0xFFBC6C25,
];

/// Legt eingebaute Bereiche und Waschprogramme an.
///
/// Zeitstempel 1 (uralt): Jede echte Änderung auf irgendeinem Gerät gewinnt
/// beim Zusammenführen gegen diese Vorbelegung. Feste IDs verhindern
/// Doppelte, wenn zwei Geräte unabhängig eingerichtet wurden; darum müssen
/// sie auch nicht zum Familienserver (`hubDirty = false`).
Future<void> seedBuiltins(DataContext ctx) async {
  final db = ctx.db;
  const seedTime = 1;
  await db.transaction(() async {
    for (final a in BuiltinArea.values) {
      await db
          .into(db.areas)
          .insert(
            AreasCompanion.insert(
              id: a.id,
              updatedAt: seedTime,
              seq: ctx.nextSeq(),
              sortOrder: Value(a.index),
              hubDirty: const Value(false),
            ),
            mode: InsertMode.insertOrIgnore,
          );
    }
    for (final p in BuiltinLaundryProgram.values) {
      await db
          .into(db.laundryPrograms)
          .insert(
            LaundryProgramsCompanion.insert(
              id: p.id,
              updatedAt: seedTime,
              seq: ctx.nextSeq(),
              // Name kommt aus der Übersetzung, solange niemand ihn ändert.
              name: '',
              minutes: p.minutes,
              sortOrder: Value(p.index),
              hubDirty: const Value(false),
            ),
            mode: InsertMode.insertOrIgnore,
          );
    }
  });
}
