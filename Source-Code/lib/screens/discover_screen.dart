import 'package:flutter/material.dart';
import '../state/mealiva_state.dart';
import 'meal_details_screen.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key, required this.state});

  final MealivaState state;

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  String _selectedTag = 'All';
  String _searchQuery = '';
  String _sortBy = 'distance';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.state.meals.where((m) {
      final matchesTag = _selectedTag == 'All' || m.tag == _selectedTag;
      final matchesQuery = m.title.toLowerCase().contains(_searchQuery) ||
          m.donor.toLowerCase().contains(_searchQuery) ||
          m.area.toLowerCase().contains(_searchQuery);
      return matchesTag && matchesQuery;
    }).toList();

    if (_sortBy == 'distance') {
      filtered.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));
    } else {
      filtered.sort((a, b) => b.portions.compareTo(a.portions));
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          decoration: const InputDecoration(
            hintText: 'Search by food, donor, or area...',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          onChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
        ),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          value: _sortBy,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: const [
            DropdownMenuItem(value: 'distance', child: Text('Sort by: Nearest First')),
            DropdownMenuItem(value: 'portions', child: Text('Sort by: Most Portions')),
          ],
          onChanged: (v) => setState(() => _sortBy = v ?? 'distance'),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          children: ['All', 'Vegetarian', 'Vegan', 'Halal', 'Gluten-Free']
              .map((tag) {
            return ChoiceChip(
              label: Text(tag),
              selected: _selectedTag == tag,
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
                'No matching meals found.',
                style: TextStyle(color: Color(0xFF6B7280)),
              ),
            ),
          )
        else
          ...filtered.map(
            (meal) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            meal.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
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
                    const SizedBox(height: 4),
                    Text(
                      'By ${meal.donor} • ${meal.area} (${meal.distanceKm} km)',
                      style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                    ),
                    Text(
                      '${meal.portions} portions • Pickup: ${meal.pickupWindow}',
                      style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => MealDetailsScreen(
                                state: widget.state,
                                meal: meal,
                              ),
                            ),
                          );
                        },
                        child: const Text('View & Request Meal'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
