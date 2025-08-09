# Release setup (TestFlight + Play)

## iOS (TestFlight)
1. Create App ID and bundle ID (e.g. `com.yourorg.canoepolo.rules`). Update `ios/Runner.xcodeproj` and `ios/fastlane/Appfile`.
2. In App Store Connect, create the app. Add "Access to API" key (Issuer ID, Key ID, Private Key).
3. In GitHub repo → Settings → Secrets and variables → Actions → New repository secrets:
   - `APP_STORE_CONNECT_API_KEY_ID`
   - `APP_STORE_CONNECT_API_KEY_ISSUER_ID`
   - `APP_STORE_CONNECT_API_KEY_KEY` (paste the **contents** of `.p8` key)
4. On mac, run once locally to create signing files or use automatic signing.
5. Trigger the workflow manually with platform=`ios`.

## Android (Play Console)
1. Create Play Console app using package name (e.g. `com.yourorg.canoepolo.rules`). Update `android/app/build.gradle` + `android/fastlane/Appfile`.
2. Generate upload keystore:
   ```bash
   keytool -genkey -v -keystore upload-keystore.jks -alias upload -keyalg RSA -keysize 2048 -validity 10000
   ```
3. Base64 the keystore and store as a secret:
   ```bash
   base64 upload-keystore.jks | pbcopy
   ```
   Add secrets:
   - `ANDROID_KEYSTORE_BASE64`
   - `KEYSTORE_PASSWORD`
   - `KEY_ALIAS` (e.g. `upload`)
   - `KEY_PASSWORD`
   - `GOOGLE_PLAY_JSON` (paste contents of service account JSON)
4. Trigger workflow with platform=`android`.

## Firebase
Run:
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
This generates `lib/firebase_options.dart`.

## Versioning
Bump `version:` in `pubspec.yaml` (e.g., `0.1.1+2`) before release.
