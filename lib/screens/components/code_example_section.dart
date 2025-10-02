import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/widget_catalog.dart';

class CodeExampleSection extends StatelessWidget {
  final WidgetCatalog widget;

  const CodeExampleSection({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Code Example',
          style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(12),
          ),
          child: SelectableText(
            widget.codeExample,
            style: GoogleFonts.jetBrainsMono(
              color: Colors.green[300],
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
