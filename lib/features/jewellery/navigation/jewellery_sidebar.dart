import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/asset_constants.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../authentication/providers/auth_provider.dart';
import '../widgets/jewellery_brand_header.dart';
import '../widgets/jewellery_menu_item.dart';

class JewelleryMenuItemData {
  final String title;
  final String iconSvgPath;
  final String routeKey;

  const JewelleryMenuItemData({
    required this.title,
    required this.iconSvgPath,
    required this.routeKey,
  });
}

class JewellerySidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final bool isCollapsed;

  // Main Menu Items (0 to 7)
  static const List<JewelleryMenuItemData> mainMenu = [
    JewelleryMenuItemData(
      title: 'Dashboard',
      iconSvgPath: AssetConstants.dashboardIcon,
      routeKey: 'dashboard',
    ),
    JewelleryMenuItemData(
      title: 'Sales',
      iconSvgPath: AssetConstants.salesIcon,
      routeKey: 'sales',
    ),
    JewelleryMenuItemData(
      title: 'Purchases',
      iconSvgPath: AssetConstants.purchaseIcon,
      routeKey: 'purchases',
    ),
    JewelleryMenuItemData(
      title: 'Inventory',
      iconSvgPath: AssetConstants.inventoryIcon,
      routeKey: 'inventory',
    ),
    JewelleryMenuItemData(
      title: 'Customers',
      iconSvgPath: AssetConstants.customersIcon,
      routeKey: 'customers',
    ),
    JewelleryMenuItemData(
      title: 'Suppliers',
      iconSvgPath: AssetConstants.suppliersIcon,
      routeKey: 'suppliers',
    ),
    JewelleryMenuItemData(
      title: 'Billing',
      iconSvgPath: AssetConstants.salesIcon,
      routeKey: 'billing',
    ),
    JewelleryMenuItemData(
      title: 'Loans / Pawn',
      iconSvgPath: AssetConstants.inventoryIcon,
      routeKey: 'pawn',
    ),
  ];

  // Analytics & Reports Items (8 to 11)
  static const List<JewelleryMenuItemData> analyticsMenu = [
    JewelleryMenuItemData(
      title: 'Central Ledger',
      iconSvgPath: AssetConstants.reportsIcon,
      routeKey: 'central_ledger',
    ),
    JewelleryMenuItemData(
      title: 'Reports',
      iconSvgPath: AssetConstants.reportsIcon,
      routeKey: 'reports',
    ),
    JewelleryMenuItemData(
      title: 'Staff Management',
      iconSvgPath: AssetConstants.customersIcon,
      routeKey: 'staff',
    ),
    JewelleryMenuItemData(
      title: 'Settings',
      iconSvgPath: AssetConstants.settingsIcon,
      routeKey: 'settings',
    ),
  ];

  static List<JewelleryMenuItemData> get allItems => [
        ...mainMenu,
        ...analyticsMenu,
      ];

  const JewellerySidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    this.isCollapsed = false,
  });

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: isCollapsed ? 76 : 260,
      child: ClipRRect(
        child: Stack(
          children: [
            // 1. Sidebar Background Image (User Attached Image)
            Positioned.fill(
              child: Image.asset(
                AssetConstants.sidebarBgImg,
                fit: BoxFit.fill,
                errorBuilder: (_, __, ___) => Image.asset(
                  AssetConstants.loginBgImg,
                  fit: BoxFit.fill,
                  errorBuilder: (_, __, ___) => Container(
                    decoration: const BoxDecoration(
                      gradient: AppColors.goldGradient,
                    ),
                  ),
                ),
              ),
            ),

            // 2. Foreground Sidebar Menu Content
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // A. Fixed Brand Header
                JewelleryBrandHeader(isCollapsed: isCollapsed),

                // B. Scrollable Menu Section
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Main Menu Items (indices 0..7)
                        ...mainMenu.asMap().entries.map((entry) {
                          final index = entry.key;
                          final item = entry.value;
                          return JewelleryMenuItem(
                            title: item.title,
                            iconSvgPath: item.iconSvgPath,
                            isSelected: selectedIndex == index,
                            isCollapsed: isCollapsed,
                            onTap: () => onItemSelected(index),
                          );
                        }),

                        const SizedBox(height: 16),

                        // Section Header: ANALYTICS & REPORTS
                        if (!isCollapsed)
                          Padding(
                            padding: const EdgeInsets.only(left: 20, top: 4, bottom: 8),
                            child: Text(
                              'ANALYTICS & REPORTS',
                              style: GoogleFonts.poppins(
                                fontSize: 10.5,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),

                        // Analytics Menu Items (indices 8..11)
                        ...analyticsMenu.asMap().entries.map((entry) {
                          final index = mainMenu.length + entry.key;
                          final item = entry.value;
                          return JewelleryMenuItem(
                            title: item.title,
                            iconSvgPath: item.iconSvgPath,
                            isSelected: selectedIndex == index,
                            isCollapsed: isCollapsed,
                            onTap: () => onItemSelected(index),
                          );
                        }),
                      ],
                    ),
                  ),
                ),

                // C. Fixed Sidebar Footer
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (!isCollapsed)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppColors.success,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Rajesh Jewellery ERP v1.0',
                                style: GoogleFonts.poppins(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                      if (!isCollapsed)
                        const Divider(color: Color(0x33EBD5B5), height: 1),

                      const SizedBox(height: 6),

                      // Back to Business Selection Button
                      InkWell(
                        onTap: () async {
                          await authProvider.logoutFromBusiness();
                          if (context.mounted) {
                            context.go(AppRouter.businessSelection);
                          }
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                          child: Row(
                            mainAxisAlignment: isCollapsed
                                ? MainAxisAlignment.center
                                : MainAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.swap_horiz,
                                size: 18,
                                color: Colors.white,
                              ),
                              if (!isCollapsed) const SizedBox(width: 8),
                              if (!isCollapsed)
                                Expanded(
                                  child: Text(
                                    'Switch Business',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
