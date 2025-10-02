import 'package:flutter/material.dart';

class WidgetProperty {
  final String name;
  final String type;
  final String description;

  WidgetProperty({
    required this.name,
    required this.type,
    required this.description,
  });

  factory WidgetProperty.fromJson(Map<String, dynamic> json) {
    return WidgetProperty(
      name: json['name'],
      type: json['type'],
      description: json['description'],
    );
  }
}

class WidgetCatalog {
  final String id;
  final String name;
  final String category;
  final String description;
  final String shortDescription;
  final String difficulty;
  final List<String> useCases;
  final List<WidgetProperty> properties;
  final String codeExample;
  final String icon;
  final String color;

  WidgetCatalog({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.shortDescription,
    required this.difficulty,
    required this.useCases,
    required this.properties,
    required this.codeExample,
    required this.icon,
    required this.color,
  });

  factory WidgetCatalog.fromJson(Map<String, dynamic> json) {
    return WidgetCatalog(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      description: json['description'],
      shortDescription: json['shortDescription'],
      difficulty: json['difficulty'],
      useCases: List<String>.from(json['useCases']),
      properties: (json['properties'] as List)
          .map((p) => WidgetProperty.fromJson(p))
          .toList(),
      codeExample: json['codeExample'],
      icon: json['icon'],
      color: json['color'],
    );
  }

  Color get colorValue {
    return Color(int.parse(color.replaceFirst('#', '0xFF')));
  }
}
