# Phase 6: UI/UX Design — Mealiva Application

## 1. Design Philosophy
**Mealiva** should feel warm, welcoming, trustworthy, and effortless to use. The interface prioritizes clarity, quick scanning of meal details, and minimal friction for both posting and requesting food.

## 2. Visual Identity & Color Palette
- **Primary Color:** Fresh Leaf Green (`#2E7D32`) — represents sustainability, freshness, and community care.
- **Secondary / Accent Color:** Warm Amber (`#F59E0B`) — highlights active requests, CTAs, and dietary badges.
- **Backgrounds:** Clean Off-White (`#FAFAFA`) with crisp white cards (`#FFFFFF`) for high readability.
- **Text:** Deep Charcoal (`#1F2937`) for primary text and Muted Slate (`#6B7280`) for secondary metadata.
- **Status Colors:**
  - `Available / Accepted`: Green (`#16A34A`)
  - `Pending`: Amber (`#D97706`)
  - `Declined / Expired`: Red (`#DC2626`)

## 3. Typography & Layout
- **Font Family:** Clean, modern sans-serif (e.g., Inter / Roboto) with clear hierarchy:
  - Screen Titles: 20–24sp Bold
  - Card Titles: 16–18sp SemiBold
  - Body & Metadata: 14sp Regular / 12sp Medium
- **Card-Based Layout:** Meal listings use scannable cards showing a food photo, title, distance, portion count, pickup window, and dietary/allergen chips.
- **Spacing & Touch Targets:** Generous padding (16dp) and minimum 48dp touch targets for comfortable one-handed mobile use.

## 4. Navigation & Core Screens
- **Bottom Navigation Bar (4 Tabs):**
  1. **Discover:** Nearby meal feed, search bar, and dietary filter chips.
  2. **Post Meal:** Quick-create form for donors (photo, title, portions, allergens, pickup window).
  3. **Requests:** Two-tab view for *My Requests* (as receiver) and *Incoming Requests* (as donor).
  4. **Profile:** User details, dietary preferences, activity history, and settings.
- **Key Flows:**
  - **Onboarding:** Welcome → Register/Login → Set Location & Dietary Preferences.
  - **Request Flow:** Tap Meal Card → View Details & Allergens → Tap *Request Portion* → Track Status.
  - **Donor Flow:** Tap *Post Meal* → Fill Details → Publish → Approve/Decline Incoming Requests.

## 5. Accessibility & UX Principles
- **High Contrast & Clear Labels:** Never rely on color alone for status or allergen warnings; pair with icons and text.
- **Empty & Loading States:** Friendly illustrations/messages when no meals are nearby, and skeleton loaders during data fetch.
- **Instant Feedback:** Clear toast/snackbar confirmations for actions like posting a meal, sending a request, or approving a pickup.
