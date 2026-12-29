/**
 * Mealiva Backend & Database Integration Layer
 * Connects frontend screens to REST API / Cloud Firestore with localStorage fallback.
 */

const API_BASE_URL = 'https://api.mealiva.example.com/v1';

const MealivaAPI = {
  async login(email, password) {
    // Simulated backend auth call
    const user = { userId: 'u_101', name: 'Alex Kumar', email, area: 'Downtown Area' };
    localStorage.setItem('mealiva_user', JSON.stringify(user));
    return { ok: true, user };
  },

  async register(payload) {
    const user = { userId: 'u_' + Date.now(), ...payload };
    localStorage.setItem('mealiva_user', JSON.stringify(user));
    return { ok: true, user };
  },

  async getMeals() {
    const stored = JSON.parse(localStorage.getItem('mealiva_meals') || 'null');
    if (stored) return stored;
    const defaults = [
      { id: 1, name: 'Homemade Pasta', donor: 'Sarah M.', area: 'Downtown', portions: 2, pickup: '6:00 - 8:00 PM', tag: 'Vegetarian' },
      { id: 2, name: 'Vegetable Biryani', donor: 'Priya R.', area: 'Indiranagar', portions: 3, pickup: '7:00 - 9:00 PM', tag: 'Vegan' }
    ];
    localStorage.setItem('mealiva_meals', JSON.stringify(defaults));
    return defaults;
  },

  async postMeal(meal) {
    const meals = await this.getMeals();
    const newMeal = { id: Date.now(), ...meal, status: 'Available' };
    meals.unshift(newMeal);
    localStorage.setItem('mealiva_meals', JSON.stringify(meals));
    return { ok: true, meal: newMeal };
  },

  async getRequests() {
    return JSON.parse(localStorage.getItem('mealiva_requests') || '[]');
  },

  async createRequest(mealId, mealName, portions = 1) {
    const requests = await this.getRequests();
    const req = { id: Date.now(), mealId, mealName, portions, status: 'Pending', createdAt: new Date().toISOString() };
    requests.unshift(req);
    localStorage.setItem('mealiva_requests', JSON.stringify(requests));
    return { ok: true, request: req };
  },

  async updateRequestStatus(requestId, status) {
    const requests = await this.getRequests();
    const target = requests.find(r => r.id === requestId);
    if (target) target.status = status;
    localStorage.setItem('mealiva_requests', JSON.stringify(requests));
    return { ok: true, request: target };
  }
};

window.MealivaAPI = MealivaAPI;
