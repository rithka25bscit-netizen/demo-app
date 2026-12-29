# Phase 5: Feature Planning — Mealiva Application

## 1. Core Features

### 1.1 User Registration & Login
- **Registration:** Sign up using email/phone and password, with basic profile setup (name, neighborhood/location, dietary preferences).
- **Login & Session Management:** Secure sign-in, password reset, and persistent session handling.
- **Role Flexibility:** Every registered user can act as a food donor, food receiver, or both.

### 1.2 Meal Posting (Food Donors)
- **Create Listing:** Add meal title, description, photo, portion count, preparation/expiry time, and pickup window.
- **Dietary & Allergen Tags:** Tag meals (e.g., Vegetarian, Vegan, Halal, Gluten-Free) and list key ingredients/allergens.
- **Manage Listings:** Edit, pause, or mark posted meals as claimed/expired.

### 1.3 Meal Discovery (Food Receivers)
- **Nearby Feed:** Browse available meals sorted by distance and freshness.
- **Search & Filters:** Filter by dietary tags, meal type, pickup window, and availability.
- **Meal Detail View:** View full meal description, portion availability, pickup instructions, and donor profile/rating.

### 1.4 Request & Pickup Management
- **Request a Meal:** Receivers can request specific portions with an optional pickup note.
- **Approve / Decline:** Donors review incoming requests and accept or decline them.
- **Status Tracking:** Real-time status updates (`Pending`, `Accepted`, `Declined`, `Completed`, `Cancelled`).

### 1.5 Notifications & Trust
- **In-App Notifications:** Alerts for new meal requests, approvals, declines, and pickup reminders.
- **Ratings & Reporting:** Simple post-pickup feedback and a reporting option for safety or policy issues.
