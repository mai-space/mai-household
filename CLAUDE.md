# Mai Household — Hinweise für Änderungen

Haushalts-App (Flutter, Android; iOS vorbereitet) für alltägliche Arbeiten:
Aufgaben, Müllkalender, Wäsche, Fairness, Familienprofile. Lokal zuerst, ohne
Pflicht-Konto; Teilen direkt im WLAN (QR-Code) oder optional über den
selbst gehosteten Mai Hub (`mai-space/app-hub`, Paket `mai_hub_client`,
`docs/CLIENT-GUIDE.md`). KI nur optional über das Hub-Gateway.
Rezepte, Wochenplan, Ernährung und Einkaufsliste gehören zu *Meal Prep*
(`app-meal-prep`) — hier nicht wieder einbauen.
UI Deutsch/Englisch nach Systemsprache. Konzept: `project-docs/KONZEPT.md`.

## Datenschutz (Pflicht)

- Netzverkehr nur zu Geräten im WLAN und zum Hub, dessen Adresse der Nutzer
  eingetragen hat. Ohne Hub kein Netzverkehr nach außen.
- Release nur HTTPS (`network_security_config.xml`, `HubService.allowedScheme`).
- Hub-Konto (`hub_account`) nur in der verschlüsselten DB, nie in
  SharedPreferences, nie in Sicherungen (Export löscht `hub_%`).
- KI standardmäßig aus (`ai_enabled`), Zustimmungsdialog, nur Kürzel
  (P1, P2 …) statt Namen; jede Funktion muss ohne KI gehen.
- `allowBackup=false`, keine Analytics.

## Rückwärtskompatibilität (ab dem ersten verteilten Build Pflicht)

Schema v2 ist ein bewusster Neustart (alles verworfen, `from < 2`), weil es
vorher keine verteilten Builds gab. **Ab jetzt** gelten die Regeln unten.

Jedes Update muss bestehende Installationen und Daten ohne Verlust
weiterverwenden — und **Geräte mit unterschiedlichen App-Versionen müssen
sich weiter abgleichen können**.

- **Datenbank (drift, `lib/data/app_database.dart`)**
  - Nur additive Migrationen: neue Tabellen, neue Spalten *nullable oder mit
    Default*. Niemals Spalten/Tabellen löschen, umbenennen oder Typ ändern.
  - Jede Änderung: `schemaVersion` +1 und ein eigener Block `if (from < n)`
    in `onUpgrade` (alte Blöcke nie ändern), Migrationstest mit Bestandsdaten.
  - Neue geteilte Tabellen: `with SyncColumns` und in
    `AppDatabase.syncTableNames` aufnehmen; `_createIndexes` legt seq-Index,
    `hub_dirty`-Index und den Trigger `trg_<tabelle>_hub_dirty` an.
    Tabellen im Hub-Bereich `hub` (nur `profiles`) stehen in `hubTables`.
  - `hub_rev`/`hub_dirty`/`hub_node` sind lokal: nie über WLAN-Sync
    (`SyncEngine.isLocalColumn`) und nie im Hub-Datensatz.
  - Enums (Index gespeichert: `Recurrence`, `Assignment`, `ItemStatus`,
    `WasteType`, `BuiltinArea`, `LaundryStage`, `BuiltinLaundryProgram`)
    nur am Ende erweitern.
  - Eingebaute Einträge haben feste IDs (`area-…`, `prog-…`) und
    `updatedAt = 1` — nie ändern, sonst entstehen Doppelte beim Teilen.
  - Danach: `dart run build_runner build --delete-conflicting-outputs`.
- **Verschlüsselte Datenbank (`lib/data/connection/`, SQLite3 Multiple
  Ciphers, wie Doctor Hub/Fitness)** — Dateiname `mai_household.sqlite`,
  Keystore-Alias `mai_household_db_wrap` und `db.key` in `noBackupFilesDir`
  nie ändern, sonst ist die Datenbank nicht mehr lesbar. Die einmalige
  Umstellung alter, unverschlüsselter Installationen (Sicherungskopie →
  verschlüsseln → prüfen → sonst zurückspielen) muss erhalten bleiben.
- **Mai Hub (`lib/hub/`)** — Sammlungen = Tabellennamen im Bereich
  `household`, Profile als `profile` im Bereich `hub` (PROTOCOL § 9, Farbe
  `#RRGGBB`, unbekannte Felder in `extra` behalten). Felder nur erweitern.
  Profile desselben Kontos (`userId`): kleinste ID gewinnt, Verweise werden
  umgehängt (`HubService.remapProfile`). Meal Prep schreibt `profile`/`diet`
  im selben Bereich — fremde Felder nie verwerfen.
- **Sync (`lib/sync/`)** — Nachrichtenformat nur erweitern; unbekannte
  Spalten/Felder werden ignoriert. `SyncEngine` vergleicht pro Zeile
  `updatedAt` (hybride Uhr). Jede lokale Änderung an geteilten Tabellen
  muss `ctx.stamp()` setzen (`updatedAt` + `seq`) und `ctx.notifyChanged()`
  aufrufen; Löschen nur als Grabstein (`deleted = true`).
- **Einladungs-QR (`maihh:1?…`)** — Version im Schema; neue Felder optional.
- **Sicherungen (`packages/mai_backup_format`, `backup_service_io.dart`,
  `.maihh`)** — ältere Sicherungen müssen wiederherstellbar bleiben (Restore
  migriert). Manifest nur erweitern; `app` bleibt `mai_household`. Beim
  Restore bleibt die Geräte-ID (und die eigene Hub-Anmeldung) erhalten,
  `hub_state` wird geleert, geteilte Zeilen werden neu hochgeladen und bekommen neue `seq`
  über dem bisherigen Zähler und `peers` wird geleert — sonst übersehen
  Partnergeräte Änderungen. Sicherungen vor Schema v2 werden abgelehnt.
- **Widgets** — `ChoresWidgetProvider` und `LaundryWidgetProvider` nie
  umbenennen (der Launcher verweist auf `ChoresWidgetProvider`). Widget-Stand
  (`lib/home_widgets/widget_snapshot.dart`) nur erweitern; Telefon-Widget
  und Uhr berechnen den Wäsche-Zustand selbst aus `stage` + `endsAt`.
- **Mai Launcher (`SummaryProvider`, Authority `space.mai.mai_household.summary`, Spalte
  `json`)** — liefert den Widget-Stand nur an `space.mai.*`-Apps mit gleicher
  Signatur. Authority, Spalte und Stand-Format nie ändern (nur erweitern);
  der Launcher kann eine ältere oder neuere Version sein.

## Arbeitsweise

- Strings: `lib/l10n/parts/<bereich>.<de|en>.json` (neue Schlüssel anhängen),
  dann `python3 tool/merge_arb.py && flutter gen-l10n`.
- Rechenlogik (Fälligkeit, Wäsche, Fair verteilen) ist reines Dart in
  `lib/domain/` — neue Regeln immer mit Test.
- Hub lokal testen: `HUB_E2E_URL=http://127.0.0.1:8080 HUB_E2E_SETUP=<code>
  flutter test test/hub_test.dart` gegen einen frischen `app-hub`-Server.
- Prüfen vor jedem Commit: `flutter analyze` (sauber) und `flutter test`;
  bei Änderungen an `packages/mai_backup_format` dort
  `dart analyze --fatal-infos && dart test`.
- Kein `dart format` auf ganze bestehende Dateien (erzeugt fremde Diffs).
- Kommentare im Code auf Deutsch.
