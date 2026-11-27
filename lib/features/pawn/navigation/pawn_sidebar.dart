import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/asset_constants.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../authentication/providers/auth_provider.dart';

class PawnMenuItemData {
  final String title;
  final String iconSvgPath;
  final String routeKey;

  const PawnMenuItemData({
    required this.title,
    required this.iconSvgPath,
    required this.routeKey,
  });
}

class PawnSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final bool isCollapsed;

  // Exact 11 Modules Required from Reference
  static const List<PawnMenuItemData> items = [
    PawnMenuItemData(
      title: 'Dashboard',
      iconSvgPath: AssetConstants.dashboardIcon,
      routeKey: 'dashboard',
    ),
    PawnMenuItemData(
      title: 'Customers',
      iconSvgPath: AssetConstants.customersIcon,
      routeKey: 'customers',
    ),
    PawnMenuItemData(
      title: 'Pawn Loans',
      iconSvgPath: AssetConstants.loansIcon,
      routeKey: 'pawn_loans',
    ),
    PawnMenuItemData(
      title: 'Payments',
      iconSvgPath: AssetConstants.salesIcon,
      routeKey: 'payments',
    ),
    PawnMenuItemData(
      title: 'Gold Items',
      iconSvgPath: AssetConstants.inventoryIcon,
      routeKey: 'gold_items',
    ),
    PawnMenuItemData(
      title: 'Releases',
      iconSvgPath: AssetConstants.inventoryIcon,
      routeKey: 'releases',
    ),
    PawnMenuItemData(
      title: 'Receipts',
      iconSvgPath: AssetConstants.billingIcon,
      routeKey: 'receipts',
    ),
    PawnMenuItemData(
      title: 'Reports',
      iconSvgPath: AssetConstants.reportsIcon,
      routeKey: 'reports',
    ),
    PawnMenuItemData(
      title: 'Settings',
      iconSvgPath: AssetConstants.settingsIcon,
      routeKey: 'settings',
    ),
    PawnMenuItemData(
      title: 'User Management',
      iconSvgPath: AssetConstants.staffIcon,
      routeKey: 'user_management',
    ),
    PawnMenuItemData(
      title: 'Logout',
      iconSvgPath: AssetConstants.logoutIcon,
      routeKey: 'logout',
    ),
  ];

  const PawnSidebar({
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
      decoration: const BoxDecoration(
        color: Color(0xFFFFF8ED), // Ivory / Cream Background
        border: Border(
          right: BorderSide(color: Color(0xFFEBD8B5), width: 1.0),
        ),
      ),
      child: Column(
        children: [
          // Sidebar Header
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: isCollapsed ? 12 : 18,
              vertical: 16,
            ),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Color(0xFFEBD8B5), width: 1.0),
              ),
            ),
            child: isCollapsed
                ? Center(
                    child: Container(
                      width: 40,
                      height: 40,
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFC58A16), width: 1.2),
                        color: Colors.white,
                      ),
                      child: SvgPicture.asset(
                        AssetConstants.diamondSvg,
                        width: 18,
                        height: 18,
                      ),
                    ),
                  )
                : Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFFC58A16), width: 1.2),
                          color: Colors.white,
                        ),
                        child: SvgPicture.asset(
                          AssetConstants.diamondSvg,
                          width: 20,
                          height: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'RAJESH',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF241A16),
                              ),
                            ),
                            Text(
                              'PAWN LOAN PANEL',
                              style: GoogleFonts.poppins(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFF96620A),
                                letterSpacing: 0.8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),

          // Menu Items Area - Fits 100% On Screen Without Scrolling
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: items.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  final isSelected = selectedIndex == index;

                  return Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: isCollapsed ? 6 : 10,
                      vertical: 1.5,
                    ),
                    decoration: isSelected
                        ? BoxDecoration(
                            color: const Color(0xFFF8E8C5),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFC58A16), width: 1.2),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF8A5A12).withValues(alpha: 0.1),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          )
                        : BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                          ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () async {
                          if (item.routeKey == 'logout') {
                            await authProvider.logoutMain();
                            if (context.mounted) {
                              context.go(AppRouter.login);
                            }
                          } else {
                            onItemSelected(index);
                          }
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: isCollapsed ? 10 : 12,
                            vertical: 8,
                          ),
                          child: isCollapsed
                              ? Center(
                                  child: SvgPicture.asset(
                                    item.iconSvgPath,
                                    width: 19,
                                    height: 19,
                                    colorFilter: ColorFilter.mode(
                                      isSelected ? const Color(0xFF96620A) : const Color(0xFF8A5A12),
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                )
                              : Row(
                                  children: [
                                    SvgPicture.asset(
                                      item.iconSvgPath,
                                      width: 19,
                                      height: 19,
                                      colorFilter: ColorFilter.mode(
                                        isSelected ? const Color(0xFF96620A) : const Color(0xFF8A5A12),
                                        BlendMode.srcIn,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        style: GoogleFonts.poppins(
                                          fontSize: 13.5, // Increased Font Size
                                          color: const Color(0xFF241A16),
                                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (isSelected)
                                      const Icon(Icons.arrow_right, size: 18, color: Color(0xFF96620A)),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Bottom Action: Switch Panel Button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              border: Border(
                top: BorderSide(color: Color(0xFFEBD8B5), width: 1.0),
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () async {
                  await authProvider.logoutFromBusiness();
                  if (context.mounted) {
                    context.go(AppRouter.businessSelection);
                  }
                },
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Row(
                    mainAxisAlignment: isCollapsed
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.swap_horiz,
                        size: 18,
                        color: Color(0xFF8A5A12),
                      ),
                      if (!isCollapsed) const SizedBox(width: 10),
                      if (!isCollapsed)
                        Expanded(
                          child: Text(
                            'Switch Panel',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF8A5A12),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
