# Aidquiz

> **Platform:** Android & Web (Flutter)  
> **Package / Application ID:** `com.aidquiz.app` (`aidquiz`)  
> **Latest Release:** `v1.0.0` — `apk/Aidquiz.apk`  
> **Status:** Ready for Local Build & APK Generation

---

## Description

**Aidquiz** is an interactive Flutter first-aid learning and quiz application designed with a clean **red, white, and blue** Material 3 interface. It helps learners practice essential emergency response skills—covering **Basic First Aid**, **CPR**, **Burns**, **Bleeding**, **Fractures**, and a **5-question Daily First Aid Quiz**—through timed multiple-choice quizzes with instant answer feedback and explanations. Users can search and bookmark topics, review their score history, track category progress, compete on a medal-badged leaderboard, unlock achievement badges, share quiz invites/results, toggle Light/Dark mode, and manage notification reminders. All core quiz data and navigation run **100% locally offline** without requiring a backend.

---

## Application Workflow

```text
SplashScreen (2.5s fade & scale animation)
   └──► WelcomeScreen (First-aid intro + "Get Started")
           └──► MainNavigationScreen (5-Tab Bottom NavigationBar)
                   ├── HomeScreen
                   │      ├── Daily First Aid Quiz (5 Qs) ──► QuizInstructionScreen ──► QuizQuestionScreen ──► ResultScreen
                   │      ├── Search Bar & Bookmark Filter Chips (All / Bookmarked)
                   │      └── Category Cards (Basic First Aid, CPR, Burns, Bleeding, Fractures)
                   ├── QuizHistoryScreen (Attempts sorted by highest score)
                   ├── LeaderboardScreen (Top 3 Gold/Silver/Bronze podium + rankings)
                   ├── ProfileScreen (Edit Name/Username, Learning Progress, Achievements)
                   └── SettingsScreen (Dark/Light Mode, Practice Reminders, Help & Support, Logout)
```

### Quiz Execution Flow
1. **Select Topic:** Tap **Start Daily Quiz (5 Qs)** or any category card on `HomeScreen`.
2. **Instructions (`QuizInstructionScreen`):** View total questions, time limit, and rules, or tap **Share** to invite friends.
3. **Timed Quiz (`QuizQuestionScreen`):**
   - Live countdown timer (`MM:SS`) in the `AppBar` (highlights red at `<= 30s` and auto-submits at `00:00`).
   - Single-answer selection (`A`–`D` radio options) with immediate **Correct! / Incorrect** feedback and explanation.
   - **Previous** and **Next Question / Submit Quiz** buttons preserve answers across navigation.
4. **Results (`ResultScreen`):** Displays circular percentage ring, `correct / total` score, Correct/Incorrect/Skipped cards, **Retry Quiz**, **Share**, and **Home** buttons.

---

## Technical Architecture & Process

| Layer | Implementation |
|---|---|
| **Framework & Language** | Flutter & Dart (`sdk: ^3.14.3`) |
| **Design System** | Material 3 (`AppTheme.lightTheme` & `AppTheme.darkTheme`) in `lib/theme/app_theme.dart` |
| **Theme State** | `ValueNotifier<ThemeMode>` in `lib/theme/theme_controller.dart` |
| **Navigation** | `IndexedStack` + Material 3 `NavigationBar` in `lib/screens/main_navigation_screen.dart` |
| **Responsive Layout** | `ResponsiveHelper` & `ResponsiveCenter` in `lib/widgets/responsive_layout.dart` (adapts 2–4 grid columns, padding, and max width across phones & tablets) |
| **Quiz Data & Logic** | `QuizQuestion` & `QuizData` in `lib/models/quiz_question.dart` |
| **Sharing** | `QuizShareSheet` in `lib/widgets/quiz_share_sheet.dart` using `Clipboard` + channel quick-actions |
| **Android Config** | `applicationId = "com.aidquiz.app"`, `android:label="Aidquiz"`, `MainActivity.kt` in `com.aidquiz.app` |
| **Testing** | `flutter_test` widget tests in `Source-Code/test/widget_test.dart` |

### Firebase Connection Status
- **Current State:** Aidquiz runs **offline/locally** and does **not** currently include `firebase_core` or `google-services.json`, so there are no Firebase build errors or missing credential crashes when generating an APK.
- **To Enable Firebase Later (Optional):**
  1. Run `flutterfire configure` inside `Source-Code/` to generate `lib/firebase_options.dart` and `android/app/google-services.json`.
  2. Add `firebase_core` (and `cloud_firestore` / `firebase_auth` if needed) to `Source-Code/pubspec.yaml`.
  3. Initialize `await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);` in `lib/main.dart`.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── android/            # Android Gradle & Manifest (com.aidquiz.app, label: Aidquiz)
│   ├── lib/
│   │   ├── main.dart       # App entry point
│   │   ├── app.dart        # MaterialApp + Light/Dark ThemeMode listener
│   │   ├── models/
│   │   │   └── quiz_question.dart
│   │   ├── screens/
│   │   │   ├── splash_screen.dart
│   │   │   ├── welcome_screen.dart
│   │   │   ├── main_navigation_screen.dart
│   │   │   ├── home_screen.dart
│   │   │   ├── quiz_instruction_screen.dart
│   │   │   ├── quiz_question_screen.dart
│   │   │   ├── result_screen.dart
│   │   │   ├── quiz_history_screen.dart
│   │   │   ├── leaderboard_screen.dart
│   │   │   ├── profile_screen.dart
│   │   │   ├── achievements_screen.dart
│   │   │   ├── settings_screen.dart
│   │   │   └── help_support_screen.dart
│   │   ├── theme/
│   │   │   ├── app_theme.dart
│   │   │   └── theme_controller.dart
│   │   └── widgets/
│   │       ├── quiz_share_sheet.dart
│   │       └── responsive_layout.dart
│   ├── test/
│   │   └── widget_test.dart
│   ├── web/
│   └── pubspec.yaml
├── apk/                    # Output directory for release APK
├── assets/                 # App icon & screenshots
└── README.md               # Project workflow & technical documentation
```

---

## Getting Started & APK Generation

### Prerequisites
- Flutter SDK (added to `PATH`)
- Android Studio / Android SDK & JDK 17

### 1. Install Dependencies & Run Tests
```powershell
cd Source-Code
flutter pub get
flutter analyze
flutter test
```

### 2. Run on Emulator or Device
```powershell
cd Source-Code
flutter run
```

### 3. Build Release APK
```powershell
cd Source-Code
flutter build apk --release
```
Copy the generated APK from `Source-Code/build/app/outputs/flutter-apk/app-release.apk` to `apk/Aidquiz.apk`:
```powershell
Copy-Item Source-Code\build\app\outputs\flutter-apk\app-release.apk apk\Aidquiz.apk
```
