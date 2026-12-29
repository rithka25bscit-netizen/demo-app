import 'package:flutter/material.dart';
import '../state/mealiva_state.dart';
import 'meal_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.state,
    required this.onNavigateTab,
  });

  final MealivaState state;
  final void Function(int index) onNavigateTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedTag = 'All';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.state.meals.where((m) {
      final matchesTag = _selectedTag == 'All' || m.tag == _selectedTag;
      final matchesSearch = m.title.toLowerCase().contains(_searchQuery);
      return matchesTag && matchesSearch;
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            _StatCard(
              value: '${filtered.length}',
              label: 'Nearby Meals',
            ),
            const SizedBox(width: 8),
            _StatCard(
              value: '${widget.state.pendingRequestCount}',
              label: 'Pending Req.',
            ),
            const SizedBox(width: 8),
            _StatCard(
              value: '${widget.state.currentUser.mealsShared}',
              label: 'Meals Shared',
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => widget.onNavigateTab(2),
                icon: const Icon(Icons.add),
                label: const Text('Post a Meal'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                onPressed: () => widget.onNavigateTab(3),
                child: const Text('My Requests'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          decoration: const InputDecoration(
            hintText: 'Search available meals...',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          onChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          children: ['All', 'Vegetarian', 'Vegan', 'Halal'].map((tag) {
            final selected = _selectedTag == tag;
            return ChoiceChip(
              label: Text(tag),
              selected: selected,
              onSelected: (_) => setState(() => _selectedTag = tag),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Text(
                'No meals match your search.',
                style: TextStyle(color: Color(0xFF6B7280)),
              ),
            ),
          )
        else
          ...filtered.map(
            (meal) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        meal.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Chip(
                      label: Text(
                        meal.tag,
                        style: const TextStyle(fontSize: 11),
                      ),
                      backgroundColor: const Color(0xFFDCFCE7),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                subtitle: Text(
                  'By ${meal.donor} • ${meal.distanceKm} km • ${meal.portions} portions\nPickup: ${meal.pickupWindow}',
                ),
                isThreeLine: true,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => MealDetailsScreen(
                        state: widget.state,
                        meal: meal,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          child: Column(
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF6B7280),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
