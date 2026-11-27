import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/asset_constants.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../authentication/providers/auth_provider.dart';
import '../widgets/business_branding.dart';
import '../widgets/business_header.dart';
import '../widgets/jewellery_card.dart';
import '../widgets/pawn_card.dart';

class BusinessSelectionScreen extends StatelessWidget {
  const BusinessSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 900;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image (assets/images/img_1.png)
          Positioned.fill(
            child: Image.asset(
              AssetConstants.businessBgImg,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) => Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.backgroundIvoryGradient,
                ),
              ),
            ),
          ),

          // Main Layout Overlay
          SafeArea(
            child: Column(
              children: [
                // Top Header Navigation Bar
                const BusinessHeader(),

                // Center Branding & Business Cards Selection Area
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const BusinessBranding(),
                          const SizedBox(height: 28),

                          // Business Cards
                          isDesktop
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    JewelleryCard(
                                      onTap: () async {
                                        await authProvider.selectBusiness('jewellery');
                                        if (context.mounted) {
                                          context.go(AppRouter.jewelleryDashboard);
                                        }
                                      },
                                    ),
                                    const SizedBox(width: 36),
                                    PawnCard(
                                      onTap: () async {
                                        await authProvider.selectBusiness('pawn');
                                        if (context.mounted) {
                                          context.go(AppRouter.pawnDashboard);
                                        }
                                      },
                                    ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    JewelleryCard(
                                      onTap: () async {
                                        await authProvider.selectBusiness('jewellery');
                                        if (context.mounted) {
                                          context.go(AppRouter.jewelleryDashboard);
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 20),
                                    PawnCard(
                                      onTap: () async {
                                        await authProvider.selectBusiness('pawn');
                                        if (context.mounted) {
                                          context.go(AppRouter.pawnDashboard);
                                        }
                                      },
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
