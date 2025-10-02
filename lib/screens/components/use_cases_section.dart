import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/widget_catalog.dart';

class UseCasesSection extends StatelessWidget {
  final WidgetCatalog widget;

  const UseCasesSection({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Use Cases',
          style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ...widget.useCases.map(
          (useCase) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.check_circle, color: widget.colorValue, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    useCase,
                    style: GoogleFonts.inter(fontSize: 16, height: 1.4),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
