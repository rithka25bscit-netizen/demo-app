# Mealiva

## 1. Application Name
**Mealiva** — Community Meal Sharing & Food Discovery Application

## 2. Application ID
`com.mealiva.app`

## 3. Application Features
- **User Registration & Login:** Secure account creation and sign-in with email/phone, password validation, and dietary preference setup (`prototype/register.html`, `prototype/login.html`).
- **Profile Management:** View and update personal details, neighborhood/area, dietary preferences, and bio (`prototype/profile.html`).
- **Home Dashboard:** Overview of nearby available meals, pending requests, meals shared, quick actions, and dietary filters (`prototype/home.html`).
- **Post a Meal:** Donors can list surplus home-cooked meals with food name, portion quantity, pickup location, availability window, dietary tags, and allergen notes (`prototype/post-meal.html`).
- **Discover Meals:** Receivers can search, filter by dietary tags (`Vegetarian`, `Vegan`, `Halal`, `Gluten-Free`), and sort meals by distance or portions (`prototype/discover.html`).
- **Meal Details:** Full meal view showing donor rating, ingredients, allergen warnings, remaining portions, and pickup instructions (`prototype/meal-details.html`).
- **Meal Request Management:** Track sent requests (`My Requests`) and approve or decline incoming requests (`Incoming`) with real-time status updates (`prototype/requests.html`).
- **Notification System:** Alerts for new nearby meals, incoming requests, and request status updates (`prototype/notifications.html`).

## 4. End Users
- **Food Donors (Providers):** Home cooks, families, and hosts with surplus meals who want to reduce food waste and share with neighbors.
- **Food Receivers (Seekers):** Students, busy professionals, and community members looking for nearby, affordable, or free home-cooked meals.
- **Community Members & Volunteers:** Dual-role participants who both share and receive meals while supporting local food-sharing initiatives.

## 5. Technical Flow
1. **Frontend (UI & Prototype):** Built with mobile-first responsive screens (`prototype/*.html`) designed for **Flutter** (`Source-Code/`) with **Riverpod** state management.
2. **Service & Integration Layer:** `prototype/api.js` (`MealivaAPI`) connects UI actions to backend endpoints with `localStorage` fallback for offline/demo persistence.
3. **Backend & Database:** Designed for **Firebase** (Firebase Auth for authentication, Cloud Firestore for `users`, `meals`, and `requests` collections, Firebase Storage for meal photos, and FCM for push notifications).
4. **End-to-End User Flow:**
   - **Register / Login** → User authenticates and sets location & dietary preferences.
   - **Post Meal (Donor)** → Meal is saved to `meals` and appears in the **Discover** feed.
   - **Discover & Request (Receiver)** → Receiver filters nearby meals, views **Meal Details**, and submits a request (`Pending` in `requests`).
   - **Approve & Pickup** → Donor receives a notification, accepts/declines the request, and both parties coordinate pickup.
