# Phase 24: Application Deployment — Mealiva Application

## 1. Deployment Overview
**Mealiva** is prepared for both **web prototype preview** (`prototype/`) and **mobile release** (Android APK / iOS via Flutter).

## 2. Mobile Build & Installation (Flutter)
1. **Clean & Fetch Dependencies:**
   ```powershell
   flutter clean
   flutter pub get
   ```
2. **Build Release APK (Android):**
   ```powershell
   flutter build apk --release
   ```
   Output APK location: `build/app/outputs/flutter-apk/app-release.apk`
3. **Install on Device:**
   ```powershell
   adb install build/app/outputs/flutter-apk/app-release.apk
   ```

## 3. Web Prototype Deployment
- All interactive prototype screens are located in `prototype/` (`index.html`, `home.html`, `login.html`, `register.html`, `profile.html`, `post-meal.html`, `discover.html`, `meal-details.html`, `requests.html`, `notifications.html`).
- Can be hosted directly via **GitHub Pages** from the `master` branch or opened locally in any modern browser.

## 4. Release Checklist
- [x] All 24 project phases documented and committed
- [x] Interactive prototype screens verified
- [x] Backend integration layer (`prototype/api.js`) & database schema ready
- [x] Repository synced to `https://github.com/rithka25bscit-netizen/demo-app.git`
