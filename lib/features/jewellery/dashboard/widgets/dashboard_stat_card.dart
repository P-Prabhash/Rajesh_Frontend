import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';

class DashboardStatCard extends StatelessWidget {
  final String label;
  final String value;
  final String? growthText;
  final bool isGrowthPositive;
  final String? description;
  final String iconSvgPath;
  final IconData? fallbackIcon;

  const DashboardStatCard({
    super.key,
    required this.label,
    required this.value,
    this.growthText,
    this.isGrowthPositive = true,
    this.description,
    required this.iconSvgPath,
    this.fallbackIcon,
  });

  @override
  Widget build(BuildContext context) {
    final growthStr = growthText ?? (isGrowthPositive ? '+12.6%' : '-3.2%');
    final descStr = description ?? 'vs last month';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Label + Gold Icon Container
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                width: 40,
                height: 40,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderColor, width: 1),
                ),
                child: SvgPicture.asset(
                  iconSvgPath,
                  colorFilter: const ColorFilter.mode(
                    AppColors.primaryDark,
                    BlendMode.srcIn,
                  ),
                  errorBuilder: (context, error, stackTrace) => Icon(
                    fallbackIcon ?? Icons.analytics_outlined,
                    color: AppColors.primaryDark,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // KPI Value
          Text(
            value,
            style: GoogleFonts.playfairDisplay(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),

          // Growth Badge & Subtitle
          Row(
            children: [
              Icon(
                isGrowthPositive ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                size: 16,
                color: isGrowthPositive ? AppColors.success : AppColors.danger,
              ),
              Text(
                growthStr,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: isGrowthPositive ? AppColors.success : AppColors.danger,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  descStr,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
