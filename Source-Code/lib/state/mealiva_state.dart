import 'package:flutter/foundation.dart';
import '../models/meal.dart';

class MealivaState extends ChangeNotifier {
  UserProfile currentUser = UserProfile(
    name: 'Alex Kumar',
    email: 'alex@example.com',
    phone: '+91 98765 43210',
    area: 'Downtown Area',
    dietaryPreference: 'Vegetarian',
    bio: 'Love sharing extra home-cooked vegetarian meals with neighbors!',
    rating: 4.8,
    mealsShared: 12,
    mealsReceived: 5,
  );

  final List<Meal> meals = [
    Meal(
      id: '1',
      title: 'Homemade Pasta',
      donor: 'Sarah M.',
      donorRating: 4.9,
      area: 'Downtown, 4th Street',
      distanceKm: 0.4,
      portions: 2,
      pickupWindow: '6:00 PM - 8:00 PM',
      tag: 'Vegetarian',
      allergens: 'Contains Dairy & Gluten',
      description:
          'Freshly cooked penne pasta with homemade tomato basil sauce, olive oil, garlic, and parmesan cheese. Packed in clean, sealed containers.',
      preparedAt: 'Today, 4:30 PM',
    ),
    Meal(
      id: '2',
      title: 'Vegetable Biryani',
      donor: 'Priya R.',
      donorRating: 4.8,
      area: 'Indiranagar',
      distanceKm: 0.8,
      portions: 3,
      pickupWindow: '7:00 PM - 9:00 PM',
      tag: 'Vegan',
      allergens: 'Nut-free',
      description:
          'Aromatic basmati rice cooked with mixed seasonal vegetables and traditional spices.',
      preparedAt: 'Today, 5:00 PM',
    ),
    Meal(
      id: '3',
      title: 'Grilled Chicken Wrap',
      donor: 'Omar K.',
      donorRating: 4.7,
      area: 'Koramangala',
      distanceKm: 1.1,
      portions: 2,
      pickupWindow: '5:30 PM - 7:30 PM',
      tag: 'Halal',
      allergens: 'Contains Gluten',
      description:
          'Whole wheat wrap with grilled chicken, crisp lettuce, and garlic yogurt sauce.',
      preparedAt: 'Today, 4:15 PM',
    ),
    Meal(
      id: '4',
      title: 'Quinoa Salad Bowl',
      donor: 'Maya L.',
      donorRating: 4.9,
      area: 'HSR Layout',
      distanceKm: 1.5,
      portions: 4,
      pickupWindow: '6:30 PM - 8:30 PM',
      tag: 'Gluten-Free',
      allergens: 'No major allergens',
      description:
          'Fresh quinoa bowl with roasted chickpeas, avocado, cherry tomatoes, and lemon dressing.',
      preparedAt: 'Today, 5:15 PM',
    ),
  ];

  final List<MealRequest> requests = [
    MealRequest(
      id: 'r1',
      mealTitle: 'Homemade Pasta (1 portion)',
      partyLabel: 'Donor: Sarah M.',
      pickupWindow: '6:00 - 8:00 PM',
      status: 'Pending',
      isIncoming: false,
    ),
    MealRequest(
      id: 'r2',
      mealTitle: 'Quinoa Salad Bowl (1 portion)',
      partyLabel: 'Donor: Maya L.',
      pickupWindow: '6:30 - 8:30 PM',
      status: 'Accepted',
      isIncoming: false,
    ),
    MealRequest(
      id: 'r101',
      mealTitle: 'Vegetable Biryani (1 portion)',
      partyLabel: 'From: Jamie L.',
      pickupWindow: '7:00 - 9:00 PM',
      status: 'Pending',
      isIncoming: true,
    ),
    MealRequest(
      id: 'r102',
      mealTitle: 'Grilled Chicken Wrap (2 portions)',
      partyLabel: 'From: Sam T.',
      pickupWindow: '5:30 - 7:30 PM',
      status: 'Pending',
      isIncoming: true,
    ),
  ];

  final List<AppNotification> notifications = [
    AppNotification(
      id: 'n1',
      type: 'New Meal',
      title: 'New meal nearby: Homemade Pasta',
      body: 'Sarah M. shared 2 portions 0.4 km away.',
      timeAgo: '5m ago',
      unread: true,
    ),
    AppNotification(
      id: 'n2',
      type: 'Request',
      title: 'New incoming request',
      body: 'Jamie L. requested 1 portion of Vegetable Biryani.',
      timeAgo: '18m ago',
      unread: true,
    ),
    AppNotification(
      id: 'n3',
      type: 'Update',
      title: 'Request Accepted',
      body: 'Maya L. accepted your request for Quinoa Salad Bowl.',
      timeAgo: '1h ago',
      unread: false,
    ),
  ];

  int get unreadNotificationCount =>
      notifications.where((n) => n.unread).length;

  int get pendingRequestCount =>
      requests.where((r) => !r.isIncoming && r.status == 'Pending').length;

  void addMeal({
    required String title,
    required int portions,
    required String location,
    required String pickupWindow,
    required String tag,
    required String description,
  }) {
    meals.insert(
      0,
      Meal(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        donor: '${currentUser.name} (You)',
        donorRating: currentUser.rating,
        area: location,
        distanceKm: 0.1,
        portions: portions,
        pickupWindow: pickupWindow,
        tag: tag,
        allergens: 'Check description',
        description: description.isEmpty
            ? 'Freshly prepared home-cooked meal.'
            : description,
        preparedAt: 'Just now',
      ),
    );
    currentUser.mealsShared += 1;
    notifyListeners();
  }

  bool requestMealPortion(Meal meal) {
    if (meal.portions <= 0) return false;
    meal.portions -= 1;
    requests.insert(
      0,
      MealRequest(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        mealTitle: '${meal.title} (1 portion)',
        partyLabel: 'Donor: ${meal.donor}',
        pickupWindow: meal.pickupWindow,
        status: 'Pending',
        isIncoming: false,
      ),
    );
    notifyListeners();
    return true;
  }

  void updateRequestStatus(String requestId, String status) {
    final index = requests.indexWhere((r) => r.id == requestId);
    if (index != -1) {
      requests[index].status = status;
      notifyListeners();
    }
  }

  void markAllNotificationsRead() {
    for (final n in notifications) {
      n.unread = false;
    }
    notifyListeners();
  }

  void markNotificationRead(String id) {
    final index = notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      notifications[index].unread = false;
      notifyListeners();
    }
  }

  void simulateNotification() {
    notifications.insert(
      0,
      AppNotification(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: 'New Meal',
        title: 'Freshly posted: Paneer Tikka Wrap',
        body: 'Arjun S. shared 3 portions in your area.',
        timeAgo: 'Just now',
        unread: true,
      ),
    );
    notifyListeners();
  }

  void updateProfile({
    required String name,
    required String email,
    required String phone,
    required String area,
    required String dietaryPreference,
    required String bio,
  }) {
    currentUser.name = name;
    currentUser.email = email;
    currentUser.phone = phone;
    currentUser.area = area;
    currentUser.dietaryPreference = dietaryPreference;
    currentUser.bio = bio;
    notifyListeners();
  }
}
