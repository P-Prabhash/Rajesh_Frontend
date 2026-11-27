import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants/asset_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class DesktopSidebarItem {
  final String title;
  final String iconSvgPath;
  final String route;

  const DesktopSidebarItem({
    required this.title,
    required this.iconSvgPath,
    required this.route,
  });
}

class DesktopNavigation extends StatelessWidget {
  final List<DesktopSidebarItem> items;
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const DesktopNavigation({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: AppColors.sidebarBackground,
      child: Column(
        children: [
          // Sidebar Top Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.borderColor, width: 1.0),
              ),
            ),
            child: Row(
              children: [
                SvgPicture.asset(
                  AssetConstants.rajeshLogoSvg,
                  width: 32,
                  height: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'RAJESH',
                        style: AppTextStyles.brandTitle.copyWith(fontSize: 16),
                      ),
                      Text(
                        'GOLD & PAWN',
                        style: AppTextStyles.brandSubtitle.copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Menu Items List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 12),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final isSelected = selectedIndex == index;

                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Material(
                    color: isSelected ? AppColors.activeColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    child: ListTile(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      leading: SvgPicture.asset(
                        item.iconSvgPath,
                        width: 20,
                        height: 20,
                        colorFilter: ColorFilter.mode(
                          isSelected ? Colors.white : AppColors.secondary,
                          BlendMode.srcIn,
                        ),
                      ),
                      title: Text(
                        item.title,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: isSelected ? Colors.white : AppColors.textPrimary,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
                      onTap: () => onItemSelected(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
