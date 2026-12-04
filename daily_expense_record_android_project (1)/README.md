# Daily Expense Record — Android APK Project

This ready-to-build Android project wraps your standalone `daily_expense_record.html` into a 100% offline Android APK (`com.dailyexpenserecord.app`).

## Features Wired for Android
- **100% Offline & Zero Network Permissions**: Runs from `app/src/main/assets/index.html` via `WebViewAssetLoader` (`https://appassets.androidplatform.net/assets/index.html`) so `localStorage` and AES-GCM encrypted backups (`crypto.subtle`) work reliably.
- **Native File Import**: Android file picker wired to `<input type="file">` for JSON, encrypted `.enc.json`, and CSV imports.
- **Native File Export**: Intercepts `blob:` and `data:` downloads and saves JSON/CSV/HTML backups directly into your phone's **Downloads** folder (Android 10+) or Save dialog (Android 7–9).
- **Native Monthly PDF Report**: Bridges `window.print()` directly to Android's system Print / Save as PDF manager.
- **Adaptive Launcher Icons**: Includes vector adaptive icons (`mipmap-anydpi-v26`) plus legacy density buckets (`mdpi` through `xxxhdpi`).

## Toolchain Requirements
- **Android Gradle Plugin (AGP):** `8.5.2`
- **Gradle:** `8.7` (specified in `gradle/wrapper/gradle-wrapper.properties`)
- **JDK:** `17`
- **Android Studio:** **Koala (2024.1.1) or newer** (earlier versions such as Giraffe do not support AGP 8.5.2)

## Option 1 — Build APK in the Cloud (No Android Studio Needed)
1. Upload the contents of this folder to a new GitHub repository.
2. Open the **Actions** tab and run **Build Android APK** (or let it trigger automatically on push). The workflow installs JDK 17 and Gradle 8.7 via `gradle/actions/setup-gradle@v4` and runs `gradle assembleDebug assembleRelease` directly (no `gradlew` binary required).
3. Download **`daily-expense-record-release-apk`** from the workflow run's Artifacts and install the `.apk` on your phone.

## Option 2 — Build APK Locally with Android Studio or Gradle CLI
1. Open this folder in **Android Studio Koala (2024.1.1) or newer** with **JDK 17**.
2. Wait for Gradle Sync to finish (Android Studio reads Gradle 8.7 from `gradle/wrapper/gradle-wrapper.properties`).
3. Choose **Build → Build Bundle(s) / APK(s) → Build APK(s)**, or run `gradle assembleRelease` from the terminal (if you prefer `./gradlew`, run `gradle wrapper` once to generate `gradlew`, `gradlew.bat`, and `gradle-wrapper.jar` locally).
4. Install `app/build/outputs/apk/release/app-release.apk` on your Android device.

## Updating the HTML Later
Replace `app/src/main/assets/index.html` with any newer `daily_expense_record.html` file and re-run the build.
