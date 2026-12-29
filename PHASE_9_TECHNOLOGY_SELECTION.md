# Phase 9: Technology Selection — Mealiva Application

## 1. Frontend (Mobile Application)
- **Framework:** **Flutter** (Dart) — single codebase for Android and iOS with fast UI rendering and rich Material/Cupertino widgets.
- **State Management:** **Riverpod** (or Provider) — clean, testable state management for meal feeds, requests, and user sessions.
- **Local Storage:** **SharedPreferences / Hive** — lightweight offline caching for user preferences and recent listings.

## 2. Backend & Database
- **Backend-as-a-Service (BaaS):** **Firebase** (or Supabase)
  - **Authentication:** Firebase Auth (Email/Password, Phone OTP).
  - **Database:** Cloud Firestore — real-time syncing for meal listings and request status updates (`Pending → Accepted → Completed`).
  - **Media Storage:** Firebase Storage — storing meal photos uploaded by donors.
  - **Notifications:** Firebase Cloud Messaging (FCM) — push notifications for new requests and approvals.

## 3. Location & Maps
- **Geolocation:** `geolocator` package — fetch user coordinates to calculate distances to nearby meals.
- **Geocoding / Maps (Optional):** Google Maps Flutter plugin for pickup area previews.

## 4. Development & Collaboration Tools
- **Version Control:** Git & GitHub (`https://github.com/rithka25bscit-netizen/demo-app.git`)
- **IDE:** Visual Studio Code / Android Studio
- **Testing:** `flutter_test` for unit and widget tests.
