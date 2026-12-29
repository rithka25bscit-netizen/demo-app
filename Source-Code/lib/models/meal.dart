class Meal {
  Meal({
    required this.id,
    required this.title,
    required this.donor,
    required this.donorRating,
    required this.area,
    required this.distanceKm,
    required this.portions,
    required this.pickupWindow,
    required this.tag,
    required this.allergens,
    required this.description,
    required this.preparedAt,
  });

  final String id;
  final String title;
  final String donor;
  final double donorRating;
  final String area;
  final double distanceKm;
  int portions;
  final String pickupWindow;
  final String tag;
  final String allergens;
  final String description;
  final String preparedAt;
}

class MealRequest {
  MealRequest({
    required this.id,
    required this.mealTitle,
    required this.partyLabel,
    required this.pickupWindow,
    required this.status,
    required this.isIncoming,
  });

  final String id;
  final String mealTitle;
  final String partyLabel;
  final String pickupWindow;
  String status;
  final bool isIncoming;
}

class AppNotification {
  AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.timeAgo,
    this.unread = true,
  });

  final String id;
  final String type;
  final String title;
  final String body;
  final String timeAgo;
  bool unread;
}

class UserProfile {
  UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.area,
    required this.dietaryPreference,
    required this.bio,
    required this.rating,
    required this.mealsShared,
    required this.mealsReceived,
  });

  String name;
  String email;
  String phone;
  String area;
  String dietaryPreference;
  String bio;
  double rating;
  int mealsShared;
  int mealsReceived;
}
