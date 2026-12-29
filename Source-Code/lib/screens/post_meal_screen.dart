import 'package:flutter/material.dart';
import '../state/mealiva_state.dart';

class PostMealScreen extends StatefulWidget {
  const PostMealScreen({super.key, required this.state});

  final MealivaState state;

  @override
  State<PostMealScreen> createState() => _PostMealScreenState();
}

class _PostMealScreenState extends State<PostMealScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _portionsController = TextEditingController(text: '2');
  final _locationController = TextEditingController();
  final _pickupController =
      TextEditingController(text: 'Today, 6:00 PM - 8:00 PM');
  final _notesController = TextEditingController();
  String _tag = 'Vegetarian';

  @override
  void dispose() {
    _titleController.dispose();
    _portionsController.dispose();
    _locationController.dispose();
    _pickupController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _publish() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.state.addMeal(
      title: _titleController.text.trim(),
      portions: int.tryParse(_portionsController.text.trim()) ?? 1,
      location: _locationController.text.trim(),
      pickupWindow: _pickupController.text.trim(),
      tag: _tag,
      description: _notesController.text.trim(),
    );
    _titleController.clear();
    _locationController.clear();
    _notesController.clear();
    _portionsController.text = '2';

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Meal published!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Post a Meal',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Food Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Enter a food name'
                      : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _portionsController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Quantity (Portions)',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) {
                    final n = int.tryParse(v ?? '');
                    if (n == null || n < 1) return 'Enter at least 1 portion';
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _locationController,
                  decoration: const InputDecoration(
                    labelText: 'Pickup Location',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Enter pickup location'
                      : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _pickupController,
                  decoration: const InputDecoration(
                    labelText: 'Availability (Pickup Window)',
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Enter pickup window'
                      : null,
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: _tag,
                  decoration: const InputDecoration(
                    labelText: 'Dietary Tag',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Vegetarian', child: Text('Vegetarian')),
                    DropdownMenuItem(value: 'Vegan', child: Text('Vegan')),
                    DropdownMenuItem(value: 'Halal', child: Text('Halal')),
                    DropdownMenuItem(value: 'Gluten-Free', child: Text('Gluten-Free')),
                  ],
                  onChanged: (v) => setState(() => _tag = v ?? 'Vegetarian'),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _notesController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Description & Allergens',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: _publish,
                  child: const Text('Publish Meal'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
