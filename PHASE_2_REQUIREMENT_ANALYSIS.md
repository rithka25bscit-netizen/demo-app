# Phase 2: Requirement Analysis — Mealiva Application

## 1. Target Users & Roles
- **Meal Sharers (Providers):** Users who have extra home-cooked meals or surplus food and want to share them with neighbors or community members.
- **Food Seekers (Consumers):** Users looking for nearby, affordable, or free home-cooked meals and surplus food.
- **Community Moderators / Admins (Optional):** Users who oversee safety, report handling, and community guidelines.

## 2. Core User Needs

### 2.1 Sharing Meals
- **Post a Meal:** Providers need a quick way to list available meals with a title, description, photo, portion count, dietary tags (vegetarian, vegan, halal, gluten-free), and pickup window.
- **Allergen & Ingredient Transparency:** Clear labeling of ingredients and potential allergens so seekers can make safe choices.
- **Availability Management:** Ability to mark a meal as available, claimed, or expired.

### 2.2 Finding Food
- **Location-Based Discovery:** Seekers need to browse or search for available meals nearby using distance/radius filters.
- **Filtering & Search:** Filter by dietary preferences, meal type, pickup time, and availability.
- **Meal Details View:** View portion size, ingredients, pickup instructions, and provider rating/profile before requesting.

### 2.3 Managing Requests
- **Request a Meal:** Seekers can send a pickup request for a specific meal and portion count.
- **Approve / Decline Requests:** Providers can review incoming requests, accept or decline them, and notify the seeker.
- **Request Status Tracking:** Both parties can track request states (`Pending`, `Accepted`, `Declined`, `Completed`, `Cancelled`).
- **Pickup Coordination:** In-app status updates or messaging to confirm pickup time and location.

## 3. System & Data Requirements
- **User Authentication & Profiles:** Basic profile with name, location/area, dietary preferences, and trust/rating history.
- **Real-Time Notifications:** Alerts for new meal requests, request approvals/declines, and pickup reminders.
- **Data Persistence:** Reliable storage for user profiles, meal listings, and request histories.
- **Safety & Trust:** Reporting mechanism for inappropriate listings or no-shows, plus clear food safety disclaimers.
