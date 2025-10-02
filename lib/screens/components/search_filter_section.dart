import 'package:flutter/material.dart';

import '../../models/widget_catalog.dart';
import '../../services/widget_service.dart';

class SearchFilterSection extends StatelessWidget {
  final List<WidgetCatalog> widgets;
  final String searchQuery;
  final String selectedCategory;
  final Function(String) onSearchChanged;
  final Function(String) onCategoryChanged;

  const SearchFilterSection({
    super.key,
    required this.widgets,
    required this.searchQuery,
    required this.selectedCategory,
    required this.onSearchChanged,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildSearchBar(),
          const SizedBox(height: 16),
          _buildCategoryFilter(context),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return TextField(
      onChanged: onSearchChanged,
      decoration: InputDecoration(
        hintText: 'Search widgets...',
        prefixIcon: const Icon(Icons.search),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.grey[100],
      ),
    );
  }

  Widget _buildCategoryFilter(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: WidgetService.getCategories(widgets).length + 1,
        itemBuilder: (context, index) {
          final categories = ['All', ...WidgetService.getCategories(widgets)];
          final category = categories[index];
          final isSelected = category == 'All' 
              ? selectedCategory.isEmpty 
              : category == selectedCategory;

          return Padding(
            padding: EdgeInsets.only(
              right: index < categories.length - 1 ? 12 : 0,
            ),
            child: FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                onCategoryChanged(selected && category != 'All' ? category : '');
              },
              backgroundColor: Colors.grey[100],
              selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
              checkmarkColor: Theme.of(context).primaryColor,
            ),
          );
        },
      ),
    );
  }
}
