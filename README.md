# Canoe Polo Rules — Flutter Starter

A clean Flutter starter to teach the rules of Canoe Polo (ICF 2025). Includes lesson/quiz scaffolding, rule references, and a Quick Find screen.

## Quick start
1) Ensure Flutter 3.22+ and Dart 3.5+ are installed.
2) Create a Firebase project (iOS + Android). Run:
   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
   This will generate `lib/firebase_options.dart`. Commit it.
3) Install deps and run build:
   ```bash
   flutter pub get
   dart run build_runner build -d
   flutter run
   ```

## Structure
```
lib/
  app.dart
  main.dart
  core/ (router, theme, env)
  features/
    lessons/ (models, repo, list/detail UI)
    quizzes/ (models, repo, quiz UI)
    rules/ (index + explorer UI)
    quickfind/ (fast answers)
    signals/ (ref signals deck)
  shared/ (firebase service, utils)
assets/ (images/gifs placeholders)
```

## Notes
- Generated files (`*.g.dart` / `*.freezed.dart`) are produced by build_runner.
- Add your own content in Firestore or swap to bundled JSON during prototyping.
- Remote Config keys (suggested): `rules_pdf_url`, `show_future_rules_tile`, `local_rules_enabled`.


## Push to GitHub
```bash
chmod +x scripts/init_and_push.sh
./scripts/init_and_push.sh git@github.com:YOUR_ORG/canoe_polo_rules.git
```
Then open **SETUP_RELEASE.md** to wire up TestFlight and Play Console via GitHub Actions.

