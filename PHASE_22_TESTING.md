# Phase 22: Testing — Mealiva Application

## 1. Test Summary
All core **Mealiva** prototype screens and backend integration flows were verified against functional and UI requirements.

## 2. Feature Test Cases

| ID | Feature | Test Case | Expected Result | Status |
| :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Registration (`register.html`) | Submit form with mismatched passwords | Displays `"Passwords do not match."` error | **PASS** |
| **TC-02** | Registration (`register.html`) | Submit valid registration details | Shows success banner with user's name | **PASS** |
| **TC-03** | Login (`login.html`) | Toggle password visibility & submit valid credentials | Password toggles; shows `"Signed in securely!"` | **PASS** |
| **TC-04** | Profile (`profile.html`) | Update name and area, click Save Changes | Updates header avatar/name and shows confirmation | **PASS** |
| **TC-05** | Home Dashboard (`home.html`) | Filter meals by dietary tag & search | Updates meal count and displayed cards | **PASS** |
| **TC-06** | Post Meal (`post-meal.html`) | Submit new meal with name, portions, location, window | Appends meal to Posted Meals list | **PASS** |
| **TC-07** | Discover Meals (`discover.html`) | Sort by distance/portions and request a meal | Reorders cards; shows request confirmation toast | **PASS** |
| **TC-08** | Meal Details (`meal-details.html`) | Click `Request 1 Portion` | Decrements remaining portions and shows toast | **PASS** |
| **TC-09** | Requests (`requests.html`) | Accept/Decline incoming request; Cancel/Complete own request | Updates status badge immediately | **PASS** |
| **TC-10** | Notifications (`notifications.html`) | Mark all read & simulate new alert | Unread counter updates accurately | **PASS** |
| **TC-11** | Backend API (`api.js`) | Persist meals and requests via `localStorage` | Data persists across calls | **PASS** |

## 3. Identified Issues / Notes
- **Cross-page state:** Individual prototype HTML pages use local in-memory arrays unless wired to `MealivaAPI` (`api.js`) for shared `localStorage` state.
- **Production readiness:** Replace `localStorage` fallback in `api.js` with live Firebase Auth / Cloud Firestore calls in the Flutter production build.
