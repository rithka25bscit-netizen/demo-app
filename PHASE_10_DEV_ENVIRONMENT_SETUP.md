# Phase 10: Development Environment Setup — Mealiva Application

## 1. Required Tools & Current Status
| Tool | Purpose | Current Status |
| :--- | :--- | :--- |
| **Git** (`2.56.1`) | Version control & GitHub sync | Installed & configured (`origin` → `demo-app.git`) |
| **Python** (`3.15.0`) | Automation & changelog scripts | Installed |
| **Flutter SDK** | Cross-platform mobile app development | Needs local PATH / permission verification (`flutter doctor`) |
| **Android SDK / ADB** | Android emulator & device debugging | Installed; ADB daemon needs local start (`adb start-server`) |
| **VS Code / Android Studio** | IDE with Flutter & Dart extensions | Recommended for development |

## 2. Setup & Configuration Steps

### 2.1 Verify Flutter & Dart
```powershell
flutter --version
flutter doctor
```
Ensure all checks (Flutter, Android toolchain, VS Code/Android Studio) pass.

### 2.2 Configure Git Identity & Remote
```powershell
git config user.name "rithka25bscit-netizen"
git config user.email "rithka25bscit-netizen@users.noreply.github.com"
git remote -v
```

### 2.3 Initialize Flutter Project (in `Source-Code/`)
```powershell
cd Source-Code
flutter create mealiva
cd mealiva
flutter pub get
```

### 2.4 Configure Firebase (Optional for Backend)
1. Create a Firebase project in the Firebase Console.
2. Install the FlutterFire CLI:
   ```powershell
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```
3. Enable **Authentication**, **Cloud Firestore**, **Storage**, and **Cloud Messaging**.
