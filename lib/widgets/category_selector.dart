import 'package:flutter/material.dart';
import '../models/category.dart';

class CategorySelector extends StatelessWidget {
  final List<Category> categories;
  final String? selectedCategoryId;
  final Function(String?) onCategorySelected;

  const CategorySelector({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.onCategorySelected,
  });

  IconData _getCategoryIcon(String categoryId) {
    switch (categoryId) {
      case 'greetings':
        return Icons.waving_hand;
      case 'food':
        return Icons.restaurant;
      case 'numbers':
        return Icons.numbers;
      case 'family':
        return Icons.family_restroom;
      case 'colors':
        return Icons.palette;
      case 'places':
        return Icons.place;
      case 'time':
        return Icons.access_time;
      case 'weather':
        return Icons.wb_sunny;
      case 'adjectives':
        return Icons.text_fields;
      case 'verbs':
        return Icons.directions_run;
      case 'alphabet':
        return Icons.abc;
      default:
        return Icons.category;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<DropdownMenuItem<String?>> items = [
      const DropdownMenuItem<String?>(
        value: null,
        child: Row(
          children: [
            Icon(Icons.category, color: Colors.blue),
            SizedBox(width: 8),
            Text('All Categories', style: TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
      ...categories.map((category) => DropdownMenuItem<String?>(
        value: category.id,
        child: Row(
          children: [
            Icon(_getCategoryIcon(category.id), color: Colors.blue),
            SizedBox(width: 8),
            Text(category.name, style: TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      )),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.shade200, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade100.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: DropdownButton<String?>(
        value: selectedCategoryId,
        hint: const Row(
          children: [
            Icon(Icons.category_outlined, color: Colors.blue),
            SizedBox(width: 8),
            Text('Select Category', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500)),
          ],
        ),
        isExpanded: true,
        underline: const SizedBox(),
        icon: const Icon(Icons.arrow_drop_down, color: Colors.blue),
        dropdownColor: Colors.white,
        borderRadius: BorderRadius.circular(12),
        items: items,
        onChanged: onCategorySelected,
      ),
    );
  }
}