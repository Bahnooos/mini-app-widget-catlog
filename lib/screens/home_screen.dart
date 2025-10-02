import 'package:flutter/material.dart';

import '../models/widget_catalog.dart';
import '../services/widget_service.dart';
import 'components/header_section.dart';
import 'components/search_filter_section.dart';
import 'components/widget_grid_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<WidgetCatalog> _widgets = [];
  List<WidgetCatalog> _filteredWidgets = [];
  String _selectedCategory = '';
  String _searchQuery = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadWidgets();
  }

  Future<void> _loadWidgets() async {
    final widgets = await WidgetService.loadWidgets();
    setState(() {
      _widgets = widgets;
      _filteredWidgets = widgets;
      _isLoading = false;
    });
  }

  void _filterWidgets() {
    setState(() {
      _filteredWidgets = _widgets;

      // Apply category filter
      if (_selectedCategory.isNotEmpty) {
        _filteredWidgets = WidgetService.filterByCategory(
          _filteredWidgets,
          _selectedCategory,
        );
      }

      // Apply search filter
      _filteredWidgets = WidgetService.searchWidgets(
        _filteredWidgets,
        _searchQuery,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  const HeaderSection(),
                  SearchFilterSection(
                    widgets: _widgets,
                    searchQuery: _searchQuery,
                    selectedCategory: _selectedCategory,
                    onSearchChanged: (value) {
                      _searchQuery = value;
                      _filterWidgets();
                    },
                    onCategoryChanged: (category) {
                      setState(() {
                        _selectedCategory = category;
                        _filterWidgets();
                      });
                    },
                  ),
                  Expanded(
                    child: WidgetGridSection(filteredWidgets: _filteredWidgets),
                  ),
                ],
              ),
      ),
    );
  }
}
