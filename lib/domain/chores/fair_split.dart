import 'dart:convert';

import 'schedule.dart';

/// Aufgabe für die faire Verteilung.
class SplitChore {
  const SplitChore({
    required this.id,
    required this.name,
    required this.minutes,
    required this.perWeek,
    this.current,
  });

  final String id;
  final String name;

  /// Aufwand je Erledigung.
  final int minutes;

  /// Wie oft pro Woche (z. B. alle 14 Tage = 0,5).
  final double perWeek;

  /// Bisher zuständig (Profil-ID) — bleibt, wenn es fair genug ist.
  final String? current;

  double get weeklyMinutes => minutes * perWeek;

  static double perWeekOf({
    required Recurrence recurrence,
    int intervalDays = 7,
    int weekdays = 0,
  }) => switch (recurrence) {
    Recurrence.floating => 7 / (intervalDays < 1 ? 1 : intervalDays),
    Recurrence.weekly => weekdays == 0
        ? 1
        : ChoreSchedule.maskCount(weekdays).toDouble(),
    Recurrence.once => 0,
  };
}

/// Person für die faire Verteilung.
class SplitPerson {
  const SplitPerson({
    required this.id,
    required this.kind,
    this.share = 1,
    this.recentMinutes = 0,
  });

  final String id;

  /// `adult` oder `child` (Haustiere machen nicht mit).
  final String kind;

  /// Anteil am Aufwand (Kinder z. B. 0,5).
  final double share;

  /// Was diese Person zuletzt (4 Wochen) schon gemacht hat — nur als
  /// Hinweis für die KI.
  final int recentMinutes;
}

/// Vorschlag: Aufgabe → Person, mit kurzer Begründung (nur KI).
class SplitProposal {
  const SplitProposal(this.assignments, {this.reasons = const {}});

  final Map<String, String> assignments;
  final Map<String, String> reasons;

  /// Wochenminuten je Person nach dem Vorschlag.
  Map<String, double> load(List<SplitChore> chores) {
    final out = <String, double>{};
    final byId = {for (final c in chores) c.id: c};
    for (final e in assignments.entries) {
      final c = byId[e.key];
      if (c == null) continue;
      out[e.value] = (out[e.value] ?? 0) + c.weeklyMinutes;
    }
    return out;
  }
}

/// Faire Verteilung wiederkehrender Aufgaben — ohne KI (Ausgleich nach
/// Wochenminuten) und mit KI über das Gateway des Familienservers.
abstract final class FairSplit {
  /// Ohne KI: größte Aufgaben zuerst an die Person, die anteilig am
  /// wenigsten hat (Ausgleich nach Wochenminuten). Bisherige Zuständige
  /// behalten ihre Aufgabe, solange sie dadurch nicht über dem Schnitt
  /// landen — so ändert sich nur, was nötig ist.
  static SplitProposal balance(
    List<SplitChore> chores,
    List<SplitPerson> people,
  ) {
    final active = people.where((p) => p.share > 0).toList();
    if (active.isEmpty) return const SplitProposal({});
    final recurring = chores.where((c) => c.perWeek > 0).toList()
      ..sort((a, b) {
        final d = b.weeklyMinutes.compareTo(a.weeklyMinutes);
        return d != 0 ? d : a.id.compareTo(b.id);
      });
    final totalShare = active.fold<double>(0, (a, p) => a + p.share);
    final total = recurring.fold<double>(0, (a, c) => a + c.weeklyMinutes);
    final load = {for (final p in active) p.id: 0.0};
    final share = {for (final p in active) p.id: p.share};
    final out = <String, String>{};
    for (final c in recurring) {
      final keep = c.current;
      if (keep != null && load.containsKey(keep)) {
        final fair = total * share[keep]! / totalShare;
        if (load[keep]! + c.weeklyMinutes <= fair + 1e-9) {
          out[c.id] = keep;
          load[keep] = load[keep]! + c.weeklyMinutes;
          continue;
        }
      }
      String? best;
      var bestRatio = double.infinity;
      for (final p in active) {
        final ratio = (load[p.id]! + c.weeklyMinutes) / share[p.id]!;
        if (ratio < bestRatio - 1e-9 ||
            (ratio - bestRatio).abs() <= 1e-9 && p.id.compareTo(best!) < 0) {
          best = p.id;
          bestRatio = ratio;
        }
      }
      out[c.id] = best!;
      load[best] = load[best]! + c.weeklyMinutes;
    }
    return SplitProposal(out);
  }

  /// Anfrage an das Familienmodell. Personen nur als Kürzel (`P1`, `P2`)
  /// mit Art — keine Namen.
  static ({List<Map<String, dynamic>> messages, Map<String, String> refs})
  request(List<SplitChore> chores, List<SplitPerson> people, {String lang = 'de'}) {
    final refs = <String, String>{};
    for (var i = 0; i < people.length; i++) {
      refs['P${i + 1}'] = people[i].id;
    }
    final back = {for (final e in refs.entries) e.value: e.key};
    final payload = {
      'people': [
        for (final p in people)
          {
            'ref': back[p.id],
            'kind': p.kind,
            'share': p.share,
            'recent_minutes': p.recentMinutes,
          },
      ],
      'chores': [
        for (final c in chores.where((c) => c.perWeek > 0))
          {
            'id': c.id,
            'name': c.name,
            'minutes': c.minutes,
            'per_week': double.parse(c.perWeek.toStringAsFixed(2)),
            if (c.current != null && back[c.current] != null)
              'current': back[c.current],
          },
      ],
    };
    final system = lang == 'de'
        ? 'Du verteilst wiederkehrende Haushaltsaufgaben fair auf eine '
              'Familie. Fair heißt: Wochenminuten entsprechend "share", '
              'Kinder bekommen altersgerechte, einfache Aufgaben, bisherige '
              'Zuständigkeiten bleiben, wenn es fair genug ist. Antworte nur '
              'mit JSON nach Schema; "reason" ist ein kurzer Satz auf Deutsch.'
        : 'You split recurring household chores fairly within a family. '
              'Fair means weekly minutes according to "share"; children get '
              'simple, age-appropriate chores; keep current assignments when '
              'fair enough. Reply with JSON only; "reason" is one short '
              'sentence in English.';
    return (
      messages: [
        {'role': 'system', 'content': system},
        {'role': 'user', 'content': jsonEncode(payload)},
      ],
      refs: refs,
    );
  }

  /// JSON-Schema der Antwort (strukturierte Ausgabe).
  static const schema = <String, dynamic>{
    'type': 'object',
    'properties': {
      'assignments': {
        'type': 'array',
        'items': {
          'type': 'object',
          'properties': {
            'chore': {'type': 'string'},
            'person': {'type': 'string'},
            'reason': {'type': 'string'},
          },
          'required': ['chore', 'person'],
        },
      },
    },
    'required': ['assignments'],
  };

  /// Antwort prüfen: nur bekannte Aufgaben und Personen, jede Aufgabe
  /// einmal. Fehlende Aufgaben ergänzt der Ausgleich ohne KI.
  static SplitProposal parse(
    String raw,
    Map<String, String> refs,
    List<SplitChore> chores,
    List<SplitPerson> people,
  ) {
    Object? json;
    try {
      json = jsonDecode(_stripFence(raw));
    } catch (_) {
      throw const FormatException('keine gültige Antwort');
    }
    if (json is! Map || json['assignments'] is! List) {
      throw const FormatException('keine Zuteilung in der Antwort');
    }
    final valid = {
      for (final c in chores)
        if (c.perWeek > 0) c.id,
    };
    final out = <String, String>{};
    final reasons = <String, String>{};
    for (final a in (json['assignments'] as List).whereType<Map>()) {
      final chore = a['chore'];
      final person = refs[a['person']];
      if (chore is! String || !valid.contains(chore) || person == null) {
        continue;
      }
      if (out.containsKey(chore)) continue;
      out[chore] = person;
      final reason = a['reason'];
      if (reason is String && reason.trim().isNotEmpty) {
        final r = reason.trim();
        reasons[chore] = r.length > 160 ? '${r.substring(0, 157)}…' : r;
      }
    }
    if (out.isEmpty) throw const FormatException('keine Zuteilung erkannt');
    // Was die KI ausgelassen hat, ohne KI ergänzen.
    final missing = chores
        .where((c) => valid.contains(c.id) && !out.containsKey(c.id))
        .toList();
    if (missing.isNotEmpty) {
      out.addAll(balance(missing, people).assignments);
    }
    return SplitProposal(out, reasons: reasons);
  }

  static String _stripFence(String s) {
    final t = s.trim();
    if (!t.startsWith('```')) return t;
    final start = t.indexOf('\n');
    final end = t.lastIndexOf('```');
    return start < 0 || end <= start ? t : t.substring(start + 1, end).trim();
  }

  /// Anteil je Art: Kinder halb, Haustiere gar nicht.
  static double shareOf(String kind) => switch (kind) {
    'child' => 0.5,
    'pet' => 0,
    _ => 1,
  };
}
