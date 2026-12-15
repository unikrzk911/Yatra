# Yatra

A Nepal travel planner built with Flutter and Firebase. Travellers plan a trip
(dates, group, budget, destination, route), get a day-by-day itinerary with a
cost estimate, send booking requests and use SOS tools. Admins manage places,
packages, routes, coordinators, bookings and hazard alerts. The app is in
English and Nepali.

**Platform:** Android only. There is no `ios/` folder, and
`lib/firebase_options.dart` only has an Android configuration.

---

## Quick start

| Computer | Run |
|---|---|
| Windows | double-click `run_yatra.bat` |
| macOS | double-click `run_yatra.command` (or `./run_yatra.command`) |

Each script installs anything missing and then launches the app:

1. Flutter, in `C:\src\flutter` or `~/development/flutter`
2. the Android command-line tools, SDK packages and an emulator
3. the Dart packages

It asks you to accept the Android SDK licences: read them and type `y`. The
first run downloads about 3–4 GB. Running it again skips everything already
installed.

Before the first run you need:

- **Windows:** Git and JDK 17 (for example [Temurin 17](https://adoptium.net/)).
  The script expects the JDK at `C:\Program Files\Eclipse Adoptium\jdk-17...`;
  edit `JAVA_HOME` at the top of `run_yatra.bat` if yours is elsewhere.
- **macOS:** Git (`xcode-select --install`) and JDK 17
  (`brew install --cask temurin@17`). On Apple Silicon the script picks an
  `arm64-v8a` emulator image automatically. The Mac script hasn't been tested
  on a real Mac yet; if a step fails, follow the manual setup below.

To use a real phone instead of the emulator, turn on **USB debugging** and
plug it in before running the script. The script uses a connected phone first.

---

## Manual setup

| Tool | Version |
|---|---|
| Flutter | stable channel, Dart **≥ 3.12.2** (`pubspec.yaml`) |
| JDK | **17** |
| Android SDK platforms | **android-36** and **android-37.0** (the app compiles against 37) |
| Android build-tools | 36.0.0 |
| Android NDK | **28.2.13676358**. Install it yourself: Gradle's automatic download fails with recent command-line tools. |
| Emulator image | `system-images;android-36;google_apis;x86_64` (or `arm64-v8a` on Apple Silicon) |

```bash
flutter doctor                      # everything except iOS/Xcode should be green
flutter doctor --android-licenses   # accept the licences
flutter pub get
flutter run                         # with an emulator or phone connected
```

Things that trip people up:

- **Windows, project on a different drive from `C:`:** builds fail with
  "Could not close incremental caches". This is already fixed by
  `kotlin.incremental=false` in `android/gradle.properties`; leave it in.
- **Emulator is very slow:** on Windows, turn on *Windows Hypervisor
  Platform* in Windows Features.
- **"Kotlin Gradle Plugin" warnings:** these are only warnings. Some Firebase
  plugins still need an update for Flutter's new Kotlin setup.

---

## Firebase

The app uses the Firebase project **`yatra-nepal-7c54d`**: Authentication
(email/password), Firestore, Storage, Cloud Functions, Cloud Messaging and
App Check.

- **No setup file to download.** `lib/firebase_options.dart` is committed and
  is all the app needs. It only identifies the project; access is controlled
  by the security rules.
- **Package name** is `com.example.yatra`. It must match the Android app
  registered in the Firebase console. Change both together if you rename it.
- **Making an admin:** in the Firebase console, open Firestore →
  `users/{uid}` and set `role` to `admin`. The app can't grant this itself.
- **App Check** is turned on in the app but not enforced. If you turn on
  enforcement, register each debug device's token: it's printed in logcat as
  "Failed to exchange debug token (…)". Add it under App Check → Apps →
  Manage debug tokens. Release builds use Play Integrity, which needs the
  real package name.

### Deploying

You need the Firebase CLI (`npm install -g firebase-tools`), then run
`firebase login`. **Always deploy with `--only`.** `firebase.json` describes
rules *and* functions, so a bare `firebase deploy` would deploy everything.

```bash
firebase deploy --only firestore:rules --project yatra-nepal-7c54d
firebase deploy --only storage --project yatra-nepal-7c54d
firebase deploy --only functions:notifications --project yatra-nepal-7c54d
```

- `firestore.rules` / `storage.rules`: who can read or write what. Users can
  never change their own `role` or `accountDisabled`. Deploying replaces the
  live rules; the console keeps a history you can roll back to.
- `functions/`: the **notifications** codebase (`notifyBookingUpdate`). It
  sends a push notification when an admin confirms, cancels or completes a
  booking, or assigns a coordinator. It needs the **Blaze** plan. The admin
  user-management functions the app calls live in a separate codebase that
  isn't in this repo; `--only functions:notifications` never touches them.

### Push notifications checklist

For push notifications to work, all three of these must be done:

1. The rules are deployed, so the app can save the phone's notification token
   in `users/{uid}.fcmTokens`.
2. The `notifications` function is deployed.
3. The traveller allowed notifications when the app asked, on the home screen.

Notifications use the high-importance **Booking updates** channel, so they
appear as popups. To test without the function, send a test message from
Firebase console → Messaging to the device's token.

---

## Tests

```bash
flutter analyze
flutter test                      # unit + widget tests
node functions/index.test.js      # Cloud Function message logic
```

---

## Translations (English / Nepali)

- The text lives in `lib/l10n/app_en.arb` and `lib/l10n/app_ne.arb`.
- After editing them, run `flutter gen-l10n` (it also runs automatically on
  build), then use the text in code as `context.l10n.someKey`.
- The app language follows the user's choice in **Profile → Language**.
- Values stored in Firestore stay in English, such as tourist type
  (`Domestic Tourist`) and booking status. They're shown through translated
  labels in `lib/l10n/l10n.dart`.
- Still English: the admin screens, local transport option names, and
  sentences the app generates (season advice, recommendation reasons).

---

## Project layout

```
lib/
  data/        built-in travel data (routes, fares, cost profiles)
  l10n/        translations
  models/      data classes (bookings, places, hazards, …)
  screens/     UI, one folder per screen; admin/ holds the admin panel
  services/    Firebase access and business logic
  widgets/     shared UI components
functions/     Cloud Function for booking push notifications
test/          unit and widget tests
firestore.rules, storage.rules, firebase.json   Firebase config
run_yatra.bat / run_yatra.command               one-step setup + run
```
