import 'package:flutter/material.dart';

import '../models/widget_catalog.dart';
import 'components/code_example_section.dart';
import 'components/demo_section.dart';
import 'components/description_section.dart';
import 'components/properties_section.dart';
import 'components/sliver_app_bar_section.dart';
import 'components/use_cases_section.dart';

class WidgetDetailScreen extends StatelessWidget {
  final WidgetCatalog widget;

  const WidgetDetailScreen({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBarSection(widget: widget),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DescriptionSection(widget: widget),
                  const SizedBox(height: 24),
                  DemoSection(widget: widget),
                  const SizedBox(height: 24),
                  UseCasesSection(widget: widget),
                  const SizedBox(height: 24),
                  PropertiesSection(widget: widget),
                  const SizedBox(height: 24),
                  CodeExampleSection(widget: widget),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
