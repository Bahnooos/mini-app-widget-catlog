import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/widget_catalog.dart';
import '../../widgets/demo_widgets.dart';

class DemoSection extends StatelessWidget {
  final WidgetCatalog widget;

  const DemoSection({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Live Demo',
          style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: _getDemoWidget(),
        ),
      ],
    );
  }

  Widget _getDemoWidget() {
    switch (widget.id) {
      case 'animated_switcher':
        return const AnimatedSwitcherDemo();
      case 'layout_builder':
        return const LayoutBuilderDemo();
      case 'interactive_viewer':
        return const InteractiveViewerDemo();
      default:
        return const Center(child: Text('Demo not available'));
    }
  }
}
