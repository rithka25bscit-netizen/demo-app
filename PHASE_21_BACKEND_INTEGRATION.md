# Phase 21: Backend Integration — Mealiva Application

## 1. Integration Architecture
The frontend communicates with the backend and database through a unified service layer ([prototype/api.js](file:///c:/Users/Dell/OneDrive/DesktopDesktop/demo%20app/prototype/api.js)) that maps UI actions to backend endpoints and database collections (`users`, `meals`, `requests`), with `localStorage` fallback for offline/demo persistence.

## 2. Connected Endpoints & Data Flows
- **Authentication:** `MealivaAPI.login()` & `MealivaAPI.register()` → `users` collection.
- **Meals Feed & Posting:** `MealivaAPI.getMeals()` & `MealivaAPI.postMeal()` → `meals` collection.
- **Request Management:** `MealivaAPI.getRequests()`, `MealivaAPI.createRequest()`, & `MealivaAPI.updateRequestStatus()` → `requests` collection.
