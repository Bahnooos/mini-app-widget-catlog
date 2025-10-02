import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/widget_catalog.dart';

class SliverAppBarSection extends StatelessWidget {
  final WidgetCatalog widget;

  const SliverAppBarSection({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          widget.name,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [widget.colorValue, widget.colorValue.withOpacity(0.8)],
            ),
          ),
          child: Center(
            child: Text(widget.icon, style: const TextStyle(fontSize: 80)),
          ),
        ),
      ),
    );
  }
}
