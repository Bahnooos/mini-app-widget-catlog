import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/widget_catalog.dart';

class WidgetService {
  static Future<List<WidgetCatalog>> loadWidgets() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/widget_catalog.json',
      );
      final data = json.decode(response);
      final widgets = (data['widgets'] as List)
          .map((json) => WidgetCatalog.fromJson(json))
          .toList();
      return widgets;
    } catch (e) {
      print('Error loading widgets: $e');
      return [];
    }
  }

  static List<WidgetCatalog> searchWidgets(
    List<WidgetCatalog> widgets,
    String query,
  ) {
    if (query.isEmpty) return widgets;

    final lowerQuery = query.toLowerCase();
    return widgets.where((widget) {
      return widget.name.toLowerCase().contains(lowerQuery) ||
          widget.category.toLowerCase().contains(lowerQuery) ||
          widget.description.toLowerCase().contains(lowerQuery) ||
          widget.shortDescription.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  static List<WidgetCatalog> filterByCategory(
    List<WidgetCatalog> widgets,
    String category,
  ) {
    if (category.isEmpty) return widgets;
    return widgets.where((widget) => widget.category == category).toList();
  }

  static List<String> getCategories(List<WidgetCatalog> widgets) {
    return widgets.map((widget) => widget.category).toSet().toList()..sort();
  }
}
