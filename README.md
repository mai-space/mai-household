# Mai Household

Haushalts-App für Paare, Familien und WGs — **lokal zuerst, ohne Pflicht-Konto**.
Rezepte, Wochenplan und Einkaufsliste stecken jetzt in der App *Meal Prep*.

- **Aufgaben:** Staubsaugen, Boden wischen, Bettwäsche … „alle N Tage nach
  letzter Erledigung“, feste Wochentage oder einmalig; reihum; Frische-Balken
  statt roter Zähler; Filter nach Person; Ausgleichs-Ansicht „Wer hat was
  gemacht“ und **Fair verteilen** (eigene Rechnung, auf Wunsch mit KI).
- **Wäsche:** Waschgang mit Programm starten, Erinnerung bei Ende an die
  zuständige Person, dann aufhängen/Trockner und wegräumen.
- **Müll:** Abfuhrkalender (auch `.ics`-Import) mit Erinnerung am Vorabend.
- **Profile:** jede Person (Erwachsene, Kinder, Haustiere) als Profil — geteilt
  mit den anderen Mai-Apps.
- **Teilen:** entweder direkt im selben WLAN per QR-Code (kein Server) oder
  über den selbst gehosteten **Familienserver** [Mai Hub](https://github.com/mai-space/app-hub)
  — Ende-zu-Ende-verschlüsselt, der Server sieht keinen Klartext.
- **KI (optional):** über das KI-Gateway des Familienservers, aus bis zur
  ausdrücklichen Zustimmung; überträgt nur Kürzel statt Namen.
- **Homescreen-Widgets (Android):** *Aufgaben heute* (direkt abhaken) und
  *Wäsche* (was läuft, was jetzt dran ist) — frei skalierbar
  (`lib/home_widgets/`, `android/…/widgets/`).
- **Uhr (Wear OS):** Aufgaben und Wäsche als Kacheln und
  Zifferblatt-Komplikationen; Aufgaben am Handgelenk abhaken. Eigenes APK
  (`android/wear`, CI-Artefakt `mai-household-wear.apk`) mit derselben
  Signatur; Daten über die gekoppelte Verbindung, ohne Netzberechtigung.

Konzept und UX-Begründung: [`project-docs/KONZEPT.md`](project-docs/KONZEPT.md)

## Entwicklung

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # nach Schema-Änderungen
python3 tool/merge_arb.py && flutter gen-l10n              # nach Text-Änderungen
flutter analyze
flutter test
flutter build apk --release
```

CI (`.github/workflows/ci.yml`) baut bei jedem Push eine Release-APK
(Artefakt `mai-household-apk`, mit Debug-Schlüssel signiert).

## Release (Google Play)

Auf dem Standard-Branch baut die CI zusätzlich signierte App-Bundles
(Artefakt `mai-household-release-aab`), sobald diese Repository-Secrets
angelegt sind: `ANDROID_KEYSTORE_BASE64`, `ANDROID_KEYSTORE_PASSWORD`,
`ANDROID_KEY_ALIAS`, `ANDROID_KEY_PASSWORD`. Upload-Schlüssel erzeugen,
Secrets anlegen, lokal signiert bauen: [`project-docs/RELEASE.md`](project-docs/RELEASE.md).
Store-Texte, Icon und Screenshots: [`store/android/`](store/android/README.md).
