import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/widget_catalog.dart';
import '../../widgets/widget_card.dart';
import '../widget_detail_screen.dart';

class WidgetGridSection extends StatelessWidget {
  final List<WidgetCatalog> filteredWidgets;

  const WidgetGridSection({
    super.key,
    required this.filteredWidgets,
  });

  @override
  Widget build(BuildContext context) {
    if (filteredWidgets.isEmpty) {
      return _buildEmptyState();
    }
    return _buildGrid(context);
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No widgets found',
            style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your search or filters',
            style: GoogleFonts.inter(color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 800 ? 3 
            : constraints.maxWidth > 600 ? 2 : 1;

        return AnimationLimiter(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              childAspectRatio: 1.2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: filteredWidgets.length,
            itemBuilder: (context, index) {
              return AnimationConfiguration.staggeredGrid(
                position: index,
                duration: const Duration(milliseconds: 375),
                columnCount: crossAxisCount,
                child: ScaleAnimation(
                  child: FadeInAnimation(
                    child: WidgetCard(
                      widget: filteredWidgets[index],
                      onTap: () => _navigateToDetail(context, index),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _navigateToDetail(BuildContext context, int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WidgetDetailScreen(
          widget: filteredWidgets[index],
        ),
      ),
    );
  }
}
