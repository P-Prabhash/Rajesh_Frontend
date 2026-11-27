import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';

class InventoryEmptyState extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onAddItemPressed;

  const InventoryEmptyState({
    super.key,
    this.title = 'No inventory stock found',
    this.subtitle = 'Register a new jewellery stock item or adjust search filters.',
    this.onAddItemPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryLight.withValues(alpha: 0.6),
                border: Border.all(color: AppColors.borderColor, width: 1.2),
              ),
              child: const Icon(
                Icons.diamond_outlined,
                size: 30,
                color: AppColors.primaryDark,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.playfairDisplay(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
            if (onAddItemPressed != null) ...[
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: onAddItemPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                ),
                icon: const Icon(Icons.add, size: 18, color: Colors.white),
                label: Text(
                  'Add Inventory Item',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
