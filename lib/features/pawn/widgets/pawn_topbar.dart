import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/asset_constants.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../authentication/providers/auth_provider.dart';

class PawnTopbar extends StatelessWidget implements PreferredSizeWidget {
  final String currentPageTitle;
  final VoidCallback onToggleSidebar;

  const PawnTopbar({
    super.key,
    required this.currentPageTitle,
    required this.onToggleSidebar,
  });

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: const Border(
          bottom: BorderSide(color: AppColors.borderColor, width: 1.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // A. Left Hamburger Expand/Collapse Toggle Button
          InkWell(
            onTap: onToggleSidebar,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.borderColor, width: 1.2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.menu,
                color: AppColors.textPrimary,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),

          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 1.2),
              color: Colors.white,
            ),
            child: SvgPicture.asset(
              AssetConstants.diamondSvg,
              width: 18,
              height: 18,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'RAJESH PAWN ERP',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryDark,
                  letterSpacing: 1.1,
                ),
              ),
              Text(
                currentPageTitle,
                style: GoogleFonts.playfairDisplay(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const Spacer(),

          // Notifications Icon
          Stack(
            children: [
              IconButton(
                tooltip: 'Pawn Alerts',
                icon: const Icon(Icons.notifications_outlined, color: AppColors.textPrimary, size: 20),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pawn Alerts: 3 loan interest reminders due.')),
                  );
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.danger,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),

          // Admin Profile Dropdown
          PopupMenuButton<String>(
            offset: const Offset(0, 48),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: AppColors.borderColor),
            ),
            color: AppColors.cardBackground,
            onSelected: (value) async {
              if (value == 'switch_business') {
                await authProvider.logoutFromBusiness();
                if (context.mounted) {
                  context.go(AppRouter.businessSelection);
                }
              } else if (value == 'logout') {
                await authProvider.logoutMain();
                if (context.mounted) {
                  context.go(AppRouter.login);
                }
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'profile',
                child: Row(
                  children: [
                    const Icon(Icons.person_outline, size: 18, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text('Admin Profile', style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'switch_business',
                child: Row(
                  children: [
                    const Icon(Icons.swap_horiz, size: 18, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text('Switch Business', style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    const Icon(Icons.logout, size: 18, color: AppColors.danger),
                    const SizedBox(width: 8),
                    Text('Sign Out', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.danger)),
                  ],
                ),
              ),
            ],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Row(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: AppColors.goldGradient,
                    ),
                    child: const Icon(Icons.person, color: Colors.white, size: 15),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Admin',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Switch Panel Quick Button
          OutlinedButton.icon(
            onPressed: () async {
              await authProvider.logoutFromBusiness();
              if (context.mounted) {
                context.go(AppRouter.businessSelection);
              }
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.borderColor),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            ),
            icon: const Icon(Icons.swap_horiz, size: 16, color: AppColors.primary),
            label: Text(
              'Switch Panel',
              style: AppTextStyles.bodySmall.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
