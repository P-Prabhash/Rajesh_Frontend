import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/asset_constants.dart';
import '../../core/routing/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../features/authentication/providers/auth_provider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leading;

  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
  });

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return AppBar(
      backgroundColor: AppColors.topbarBackground,
      elevation: 1,
      leading: leading,
      title: Row(
        children: [
          SvgPicture.asset(
            AssetConstants.rajeshLogoSvg,
            width: 32,
            height: 32,
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: AppTextStyles.brandTitle.copyWith(fontSize: 18),
          ),
        ],
      ),
      actions: [
        // Switch Business Button (Logout from panel -> returns to Business Selection)
        OutlinedButton.icon(
          onPressed: () async {
            await authProvider.logoutFromBusiness();
            if (context.mounted) {
              context.go(AppRouter.businessSelection);
            }
          },
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: AppColors.borderColor),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          icon: const Icon(Icons.swap_horiz, size: 18, color: AppColors.primary),
          label: Text(
            'Switch Business',
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Main Sign Out Button
        IconButton(
          tooltip: 'Sign Out',
          onPressed: () async {
            await authProvider.logoutMain();
            if (context.mounted) {
              context.go(AppRouter.login);
            }
          },
          icon: SvgPicture.asset(
            AssetConstants.logoutIcon,
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              AppColors.secondary,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}
