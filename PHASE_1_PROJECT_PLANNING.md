# Phase 1: Project Planning — Mealiva Application

## 1. Purpose
**Mealiva** is a mobile-first meal planning, nutrition tracking, and recipe discovery application designed to help individuals and households plan balanced meals, reduce food waste, and simplify grocery shopping.

## 2. Goals
- **Simplify Daily Meal Planning:** Enable users to organize weekly breakfast, lunch, dinner, and snack schedules in minutes.
- **Promote Healthier Eating:** Provide clear nutritional breakdowns (calories, macros, dietary tags) for every meal.
- **Reduce Food Waste & Save Time:** Automatically generate consolidated grocery lists from planned meals and suggest recipes based on available ingredients.
- **Deliver a Smooth User Experience:** Offer an intuitive, responsive, and accessible interface across mobile devices.

## 3. Requirements

### 3.1 Functional Requirements
- **User Onboarding & Profile:**
  - Dietary preferences (e.g., vegetarian, vegan, gluten-free, keto) and allergy filters.
  - Daily calorie and macronutrient targets.
- **Recipe Discovery & Management:**
  - Browse, search, and filter recipes by cuisine, prep time, ingredients, and dietary tags.
  - Save favorite recipes and create custom user recipes.
- **Weekly Meal Planner:**
  - Interactive calendar view to assign recipes to specific days and meal slots.
  - Ability to duplicate, swap, or clear planned meals.
- **Smart Grocery List:**
  - Auto-generate categorized shopping lists (produce, dairy, pantry, etc.) from the weekly meal plan.
  - Check off items, adjust quantities, and add custom items.
- **Nutrition Summary:**
  - Daily and weekly calorie/macro summaries based on planned meals.

### 3.2 Non-Functional Requirements
- **Performance:** Fast app startup and smooth scrolling (< 200ms UI response for local actions).
- **Offline Support:** Core meal plans and grocery lists remain accessible offline with local persistence.
- **Usability & Accessibility:** Clean, modern UI with readable typography, clear contrast, and intuitive navigation.
- **Maintainability:** Modular codebase following clean architecture and clear separation of UI, state, and data layers.
- **Security & Privacy:** Secure handling of user preferences and personal data.
