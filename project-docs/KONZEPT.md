# Haushalt (mai-household) — Produktkonzept

Stand: 29.12.2026 · Version 2 (Neuausrichtung)

Die Haushalts-App kümmert sich um die **alltäglichen Arbeiten** einer Familie,
WG oder eines Paares: wiederkehrende Aufgaben, Müllabfuhr, Wäsche — fair
verteilt und für alle sichtbar. **Rezepte, Wochenplan, Ernährung und
Einkaufsliste** sind in die App *Meal Prep* (`app-meal-prep`) umgezogen.

Gestaltet nach dem menschzentrierten Prozess der DIN EN ISO 9241-210.

---

## 1. Abgrenzung der Mai-Apps

| App | Zuständig für |
|-----|---------------|
| **Haushalt** | Aufgaben je Bereich, Müllkalender, Wäsche, Fairness, Familienprofile |
| **Meal Prep** | Rezepte (auch eigene), Wochenplan, Ernährung (`diet`), Einkaufsliste inkl. Sprache und Ladenmodus |
| Budget, Fitness, Doctor Hub | unverändert |
| Mai Launcher | eigener Skin; zeigt die Widgets der Apps nativ |

Alle Apps teilen über denselben selbst gehosteten **Mai Hub**
(`app-hub`, Protokoll `docs/PROTOCOL.md`) und dieselben **Profile**
(Sammlung `profile` im Bereich `hub`).

---

## 2. Nutzungskontext

### Personas

- **Lena (34), organisiert die Familie.** Will sehen, was heute dran ist, und
  nicht ständig erinnern müssen → *ein Blick auf „Heute“, Erinnerungen an die
  zuständige Person.*
- **Tom (36), macht viel, aber spontan.** → *abhaken, auch wenn es nicht
  „seine“ Aufgabe war; zählt trotzdem.*
- **Mia (15), soll helfen.** Reagiert auf klare, kleine Aufgaben, nicht auf
  Vorwürfe → *sichtbare Fairness, kein Ranking, halber Anteil als Kind.*

### Nutzungssituationen

| Situation | Konsequenz |
|-----------|------------|
| Waschmaschine läuft | Waschgang mit Programm starten; Erinnerung, wenn fertig, an die zuständige Person |
| Abends Müll | Erinnerung *am Vorabend* der Abholung |
| Putzen „wenn’s nötig ist“ | Fälligkeit relativ zur letzten Erledigung |
| Wer macht was? | Fair-verteilen-Vorschlag, auf Wunsch mit KI |

### Leitprinzipien

1. **Freundlich statt fordernd.** Zustand statt roter Zähler, kein Ranking.
2. **Lokal zuerst.** Alles funktioniert offline und ohne Konto.
3. **Teilen ist ein bewusster Schritt** — im WLAN per QR oder über den
   eigenen Familienserver, immer Ende-zu-Ende-verschlüsselt.
4. **KI ist optional.** Aus, bis sie jemand ausdrücklich erlaubt; jede
   Funktion geht auch ohne.
5. **Profile für alle.** Jede Person (Erwachsene, Kinder, Haustiere) hat ein
   Profil; Aufgaben, Wäsche und Fairness beziehen sich darauf.

---

## 3. Informationsarchitektur

```
┌──────────────────────────────────────────────┐
│  Heute   │  Aufgaben  │  Wäsche  │   Müll     │  ← NavigationBar
└──────────────────────────────────────────────┘
   ⚙ Familie & Einstellungen oben rechts (Profile, Familienserver, KI,
     Teilen im WLAN, Sicherung)
```

| Tab | Inhalt |
|-----|--------|
| **Heute** | Fällige Aufgaben (meine zuerst), Müll heute/morgen, Wäsche, die jetzt dran ist |
| **Aufgaben** | Aufgaben je Bereich, Filter nach Person, Fairness „Wer hat was gemacht“ und „Fair verteilen“ |
| **Wäsche** | Laufende Waschgänge: wäscht → aufhängen/Trockner → wegräumen, je mit zuständiger Person |
| **Müll** | Abfuhrkalender (manuell oder `.ics`-Import), Erinnerung am Vorabend |

---

## 4. Aufgaben

### 4.1 Modell

- **Bereiche/Räume**: Küche, Bad, Wohnzimmer, Schlafzimmer, Flur, Draußen,
  Allgemein (anpassbar, Icon + Farbe).
- **Aufgabe**: Name, Bereich, Aufwand (S/M/L ≈ 5/15/45 min), Wiederholung,
  Zuständige (niemand / eine Person / rotierend), Erinnerung ja/nein.
- **Wiederholungsarten** (das ist der Kern):
  - *Gleitend* — „alle 7 Tage **nach letzter Erledigung**“ (Saugen,
    Bodenwischen, Bettwäsche). Wer am Freitag statt Montag saugt, verschiebt
    den nächsten Termin. Entspricht der Realität des Putzens.
  - *Fest* — „jeden Dienstag“, „1. des Monats“ (Pflanzen gießen,
    Filter wechseln).
  - *Einmalig* — „Glühbirne Flur tauschen“.
- **Zustandsanzeige statt Fälligkeitsdatum**: Balken pro Aufgabe, der sich
  von „frisch“ bis „dran“ füllt (Anteil der verstrichenen Intervallzeit).
  Überfällig wird nicht rot, sondern einfach „voll“.

### 4.2 Vorlagen beim Einrichten

Beim Onboarding: „Was fällt bei euch an?“ — antippbare Vorlagen statt leerer
Seite, jeweils mit sinnvollem Intervall:

| Bereich | Vorlagen (Intervall) |
|---------|----------------------|
| Allgemein | Staubsaugen (7 T), Boden wischen (14 T), Staub wischen (14 T), Müll leeren (2 T) |
| Küche | Spülmaschine ausräumen (1 T), Kühlschrank auswischen (30 T), Herd/Ofen reinigen (14 T) |
| Bad | Bad putzen (7 T), Handtücher wechseln (7 T), Abfluss reinigen (30 T) |
| Schlafzimmer | Bettwäsche wechseln (14 T) |
| Wäsche | Wäsche waschen (3 T), Wäsche aufhängen/zusammenlegen |
| Draußen | Pflanzen gießen (3 T), Altglas wegbringen (14 T) |

### 4.3 Müllabfuhr

Eigener Typ, weil fest terminiert und farbcodiert: Restmüll (grau), Bio
(braun), Papier (blau), Gelber Sack/Tonne (gelb), Glas.
- Termine manuell oder per **.ics-Import** des Abfallkalenders der Kommune
  (fast alle deutschen Kommunen bieten das an; der Doctor Hub hat bisher nur
  den `.ics`-Export in `services/calendar/ics.dart` — der Import ist neu).
- Erinnerung **am Vorabend** (Uhrzeit einstellbar) an die zuständige Person,
  auf „Heute“ als Karte „Morgen: Papier + Gelber Sack“.
- Wichtig zu trennen: *Mülleimer in der Wohnung leeren* (gleitende Aufgabe)
  vs. *Tonne rausstellen* (fester Termin).

### 4.4 Zuweisung & Fairness — menschzentriert

- Zuweisung optional. „Rotierend“ wechselt nach jeder Erledigung zur nächsten
  Person.
- Abhaken durch **jede** Person möglich („Ich hab’s gemacht“ zählt, auch wenn
  es nicht meine Aufgabe war) — verhindert „war nicht meine Aufgabe“-Streit.
- **Ausgleich statt Wettbewerb**: Wochenansicht „Wer hat was gemacht“ als
  Aufwandsminuten pro Person, ohne Ranking, ohne Punkte für Kinder-Druck.
  Optional „Danke“-Reaktion auf erledigte Aufgaben (leise, positiv).
- **Benachrichtigungen sparsam**: max. eine gebündelte Tageszusammenfassung
  zu einer gewählten Uhrzeit + Müll-Vorabend. Snooze „heute nicht“ ohne
  schlechtes Gewissen (verschiebt um 1 Tag, kein Zähler).
- Urlaub/Abwesenheit: Person pausieren → rotierende Aufgaben überspringen sie.
- **Fair verteilen**: Vorschlag, wer welche wiederkehrende Aufgabe übernimmt,
  nach Aufwandsminuten pro Woche und Anteil (Erwachsene 1, Kinder ½,
  Haustiere 0). Ohne KI rechnet die App selbst (`domain/chores/fair_split.dart`);
  mit erlaubter KI kommt ein Vorschlag über das KI-Gateway des
  Familienservers, der gegen dieselben Regeln geprüft und ergänzt wird.
  Erst „Übernehmen“ ändert etwas.

---

### 4.5 Wäsche

- **Waschgang** = Programm (Name + Minuten, eingebaut: Kurz 30, Bunt 120,
  Weiß 150, Fein 60, Handtücher 140, Trockner 90; eigene ergänzbar),
  gestartet von, zuständig (optional), Stufe `washing → drying → done`.
- Zustand ergibt sich aus Stufe und `endsAt` (`domain/laundry/laundry.dart`):
  *wäscht*, *fertig – aufhängen*, *trocknet*, *trocken – wegräumen*.
  Leine rechnet mit 20 Stunden, Trockner mit Programmdauer.
- Erinnerung bei Ende an die zuständige Person, sonst an die, die gestartet
  hat. Widget und Uhr zeigen dieselben Zustände (rechnen selbst mit `endsAt`).

---

## 5. Profile, Teilen, Sync

- **Profile** (`profiles`): Name, Kürzel, Farbe, Art (`adult|child|pet`),
  Geburtsjahr, Hub-Konto (`userId`). Geteilt mit allen Mai-Apps über die
  Hub-Sammlung `profile` (Felder nach PROTOCOL § 9); unbekannte Felder
  anderer Apps bleiben in `extra` erhalten. Gehören mehrere Profile zum
  selben Konto, gewinnt die kleinste ID, Verweise werden umgehängt.
- **App-eigene Einstellungen je Person** (`members`: pausiert, Reihenfolge,
  aktiv) bleiben im Bereich `household`.
- **Familienserver (Mai Hub)**: optional. Konto mit Schlüsselpaar auf dem
  Gerät, Familie anlegen oder per Einladungs-QR beitreten, weitere Geräte per
  Kopplungs-QR, Wiederherstellungsschlüssel. Alle Inhalte werden auf dem
  Gerät verschlüsselt; der Server sieht keinen Klartext. Die Zugangsdaten
  liegen nur in der verschlüsselten Datenbank und nie in Sicherungen.
- **Ohne Server** bleibt das Teilen im selben WLAN per QR (`maihh:1`).
- **KI** (optional, über das KI-Gateway des Hubs): nur nach Zustimmung;
  übertragen werden nur Kürzel (P1, P2 …), Aufgabennamen und Minuten.

### Datenmodell (Schema v2)

```
Profile(id, name, short, color, kind, birthYear?, userId?, extra)
Member(id → Profile, paused, sortOrder, active)        ← App-Einstellungen
Area(id, name, sortOrder)
Chore(id, name, areaId, effortMinutes, recurrence, intervalDays, weekdays,
      dueDate, assignment, assigneeId?, lastDoneAt?, lastDoneBy?,
      snoozedUntil?, remind, createdAt)
ChoreCompletion(id, choreId, memberId, doneAt, effortMinutes)
WastePickup(id, type, day, assigneeId?)
LaundryProgram(id, name, minutes, sortOrder)
LaundryLoad(id, label, stage, startedAt, endsAt, startedBy, assigneeId?,
            doneAt?, doneBy?)
HubState(spaceId, cursor)                               ← nur lokal
```

Geteilte Tabellen tragen `SyncColumns` (`updatedAt` als hybride Uhr,
`seq`, `deleted`) und für den Hub `hub_rev`, `hub_dirty`, `hub_node`.

---

## 6. Nächste Schritte

- Erinnerungen über Geräte hinweg (Hub-Push, sobald das Protokoll es hat).
- Wäsche: Programme aus dem Verlauf vorschlagen.
- KI: Wochenrückblick „Wer hat was gemacht“ als kurzer, freundlicher Text.
