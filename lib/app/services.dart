import 'dart:async';

import 'package:flutter/widgets.dart';

import '../data/app_database.dart';
import '../data/data_context.dart';
import '../data/repositories/chore_repository.dart';
import '../data/repositories/household_repository.dart';
import '../data/repositories/laundry_repository.dart';
import '../services/fair_split_service.dart';
import '../home_widgets/home_widgets.dart';
import '../hub/hub_service.dart';
import '../services/reminders.dart';
import '../sync/sync_service.dart';

/// Alle Dienste der App an einem Ort (ohne zusätzliches State-Paket).
class AppServices {
  AppServices(this.ctx, {HubService? hub})
    : household = HouseholdRepository(ctx),
      chores = ChoreRepository(ctx),
      laundry = LaundryRepository(ctx),
      sync = SyncService(ctx),
      hub = hub ?? HubService(ctx),
      reminders = Reminders(ctx),
      widgets = HomeWidgets(ctx);

  final DataContext ctx;
  final HouseholdRepository household;
  final ChoreRepository chores;
  final LaundryRepository laundry;

  /// Teilen im WLAN ohne Server (QR-Code).
  final SyncService sync;

  /// Familienserver (Mai Hub), optional.
  final HubService hub;

  /// KI-Vorschlag „fair verteilen“ (über den Familienserver).
  late final FairSplitService fairSplit = FairSplitService(ctx, hub);
  final Reminders reminders;
  final HomeWidgets widgets;

  AppDatabase get db => ctx.db;

  Timer? _rescheduleTimer;
  StreamSubscription<void>? _sub;

  /// Erinnerungen nach Änderungen (auch vom anderen Gerät) neu planen.
  void watchForReminders() {
    _sub ??= ctx.db
        .tableUpdates()
        .listen((_) => scheduleReminders());
  }

  void scheduleReminders() {
    _rescheduleTimer?.cancel();
    _rescheduleTimer = Timer(const Duration(seconds: 3), () {
      reminders.reschedule().catchError((_) {});
    });
  }

  Future<void> dispose() async {
    _rescheduleTimer?.cancel();
    await _sub?.cancel();
    await widgets.dispose();
    await sync.dispose();
    await hub.dispose();
    await ctx.dispose();
    await ctx.db.close();
  }
}

class AppScope extends InheritedWidget {
  const AppScope({super.key, required this.services, required super.child});

  final AppServices services;

  /// Dienste ändern sich nie — daher ohne Abhängigkeit (auch in
  /// `initState` nutzbar).
  static AppServices of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppScope>()!.services;

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      services != oldWidget.services;
}

extension AppScopeContext on BuildContext {
  AppServices get services => AppScope.of(this);
}
