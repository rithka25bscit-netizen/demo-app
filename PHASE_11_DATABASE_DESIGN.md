# Phase 11: Database Design — Mealiva Application

## 1. Overview
The **Mealiva** database stores three core entities: **Users**, **Meals**, and **Requests**. The schema is designed for **Cloud Firestore** (NoSQL document model) and maps cleanly to relational tables if needed.

## 2. Collections / Tables

### 2.1 `users` Collection
Stores profile details, location, and dietary preferences for donors and receivers.

| Field | Type | Description |
| :--- | :--- | :--- |
| `userId` | `string` (PK) | Unique user ID (from Firebase Auth) |
| `name` | `string` | Display name |
| `email` | `string` | User email address |
| `phone` | `string` | Contact phone number |
| `area` | `string` | Neighborhood / area name |
| `latitude` | `number` | Approximate latitude for distance calculation |
| `longitude` | `number` | Approximate longitude for distance calculation |
| `dietaryPreferences` | `array<string>` | e.g., `["Vegetarian", "Gluten-Free"]` |
| `rating` | `number` | Average community rating (0.0 – 5.0) |
| `createdAt` | `timestamp` | Account creation timestamp |

### 2.2 `meals` Collection
Stores meal listings posted by food donors.

| Field | Type | Description |
| :--- | :--- | :--- |
| `mealId` | `string` (PK) | Unique meal listing ID |
| `donorId` | `string` (FK) | Reference to `users.userId` |
| `donorName` | `string` | Denormalized donor name for fast feed rendering |
| `title` | `string` | Meal title (e.g., "Homemade Pasta") |
| `description` | `string` | Ingredients, preparation notes, and allergen info |
| `photoUrl` | `string` | URL to meal image in Firebase Storage |
| `portionsTotal` | `number` | Initial number of portions |
| `portionsRemaining` | `number` | Remaining available portions |
| `dietaryTags` | `array<string>` | e.g., `["Vegetarian", "Halal"]` |
| `allergens` | `array<string>` | e.g., `["Dairy", "Gluten"]` |
| `pickupWindow` | `string` | e.g., `"6:00 PM - 8:00 PM"` |
| `latitude` | `number` | Pickup area latitude |
| `longitude` | `number` | Pickup area longitude |
| `status` | `string` | `"Available"`, `"Claimed"`, or `"Expired"` |
| `createdAt` | `timestamp` | Listing creation timestamp |

### 2.3 `requests` Collection
Stores sharing requests between food receivers and donors.

| Field | Type | Description |
| :--- | :--- | :--- |
| `requestId` | `string` (PK) | Unique request ID |
| `mealId` | `string` (FK) | Reference to `meals.mealId` |
| `mealTitle` | `string` | Denormalized meal title |
| `donorId` | `string` (FK) | Reference to `users.userId` (meal owner) |
| `receiverId` | `string` (FK) | Reference to `users.userId` (requester) |
| `receiverName` | `string` | Denormalized receiver name |
| `portionsRequested` | `number` | Number of portions requested |
| `note` | `string` | Optional pickup note from receiver |
| `status` | `string` | `"Pending"`, `"Accepted"`, `"Declined"`, `"Completed"`, `"Cancelled"` |
| `createdAt` | `timestamp` | Request creation timestamp |
| `updatedAt` | `timestamp` | Last status update timestamp |

## 3. Relationships & Indexes
- **One-to-Many (`users` → `meals`):** A user can post multiple meals (`donorId`).
- **One-to-Many (`meals` → `requests`):** A meal can receive multiple sharing requests (`mealId`).
- **Composite Indexes:**
  - `meals`: `(status, createdAt DESC)` for the Discover feed.
  - `requests`: `(donorId, status, createdAt DESC)` for Incoming Requests.
  - `requests`: `(receiverId, createdAt DESC)` for My Requests.
