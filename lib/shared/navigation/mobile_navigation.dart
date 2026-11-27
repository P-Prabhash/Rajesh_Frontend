import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants/asset_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'desktop_navigation.dart';

class MobileNavigationDrawer extends StatelessWidget {
  final List<DesktopSidebarItem> items;
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const MobileNavigationDrawer({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.sidebarBackground,
      child: Column(
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.topbarBackground,
              border: Border(bottom: BorderSide(color: AppColors.borderColor)),
            ),
            child: Row(
              children: [
                SvgPicture.asset(AssetConstants.rajeshLogoSvg, width: 48, height: 48),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('RAJESH', style: AppTextStyles.brandTitle.copyWith(fontSize: 18)),
                      Text('GOLD & PAWN', style: AppTextStyles.brandSubtitle.copyWith(fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                final isSelected = selectedIndex == index;

                return Material(
                  color: isSelected ? AppColors.activeColor : Colors.transparent,
                  child: ListTile(
                    selected: isSelected,
                    selectedTileColor: AppColors.activeColor,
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
                    onTap: () {
                      Navigator.pop(context);
                      onItemSelected(index);
                    },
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
