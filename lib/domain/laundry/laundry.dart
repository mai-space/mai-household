/// Wäsche: Ein Waschgang läuft, ist fertig (aufhängen oder in den
/// Trockner), trocknet und wird weggeräumt.
library;

/// Gespeicherter Schritt eines Waschgangs. Index gespeichert — nur am Ende
/// erweitern.
enum LaundryStage {
  /// In der Waschmaschine (bis `endsAt`).
  washing,

  /// Hängt bzw. im Trockner (bis `endsAt`).
  drying,

  /// Weggeräumt.
  done;

  static LaundryStage of(int i) =>
      i >= 0 && i < values.length ? values[i] : LaundryStage.washing;
}

/// Was gerade zu tun ist — abgeleitet aus Schritt und Uhrzeit.
enum LaundryStatus {
  washing,
  readyToHang,
  drying,
  readyToPutAway,
  done;

  /// Jemand muss etwas tun.
  bool get needsAction => this == readyToHang || this == readyToPutAway;
}

/// Eingebaute Waschprogramme (feste IDs, Name aus der Übersetzung).
enum BuiltinLaundryProgram {
  quick(30),
  colors(120),
  whites(150),
  delicate(60),
  towels(140),
  dryer(90);

  const BuiltinLaundryProgram(this.minutes);

  final int minutes;

  String get id => 'prog-$name';

  static BuiltinLaundryProgram? fromId(String id) {
    for (final p in values) {
      if (p.id == id) return p;
    }
    return null;
  }
}

abstract final class Laundry {
  /// Wie lange Wäsche auf dem Ständer trocknet, bis „wegräumen“ dran ist.
  static const lineDryHours = 20;

  static LaundryStatus status({
    required int stage,
    required int endsAt,
    required DateTime now,
  }) {
    final over = now.millisecondsSinceEpoch >= endsAt;
    return switch (LaundryStage.of(stage)) {
      LaundryStage.washing =>
        over ? LaundryStatus.readyToHang : LaundryStatus.washing,
      LaundryStage.drying =>
        over ? LaundryStatus.readyToPutAway : LaundryStatus.drying,
      LaundryStage.done => LaundryStatus.done,
    };
  }

  /// Restminuten (aufgerundet, nie negativ).
  static int minutesLeft(int endsAt, DateTime now) {
    final ms = endsAt - now.millisecondsSinceEpoch;
    if (ms <= 0) return 0;
    return (ms + 59999) ~/ 60000;
  }

  /// Ende des Trocknens: Trockner nach Programmdauer, sonst Wäscheständer.
  static int dryingEndsAt(DateTime now, {int? dryerMinutes}) => now
      .add(
        dryerMinutes == null
            ? const Duration(hours: lineDryHours)
            : Duration(minutes: dryerMinutes),
      )
      .millisecondsSinceEpoch;

  /// Reihenfolge in Listen: was jetzt zu tun ist zuerst, dann was als
  /// Nächstes fertig wird.
  static int compare(
    ({LaundryStatus status, int endsAt}) a,
    ({LaundryStatus status, int endsAt}) b,
  ) {
    int rank(LaundryStatus s) => switch (s) {
      LaundryStatus.readyToHang => 0,
      LaundryStatus.readyToPutAway => 1,
      LaundryStatus.washing => 2,
      LaundryStatus.drying => 3,
      LaundryStatus.done => 4,
    };
    final r = rank(a.status).compareTo(rank(b.status));
    return r != 0 ? r : a.endsAt.compareTo(b.endsAt);
  }
}
