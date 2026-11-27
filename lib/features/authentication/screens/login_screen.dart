import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/asset_constants.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/brand_logo.dart';
import '../widgets/login_card.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 900;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Fullscreen Background Image (assets/images/img.png)
          Positioned.fill(
            child: Image.asset(
              AssetConstants.loginBgImg,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) => Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.backgroundIvoryGradient,
                ),
              ),
            ),
          ),

          // Content Layer
          SafeArea(
            child: isDesktop
                ? _buildDesktopContent(context)
                : _buildMobileContent(context),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopContent(BuildContext context) {
    return Row(
      children: [
        // Left Spacer over Jewellery Image & Golden Swoosh
        const Expanded(
          flex: 11,
          child: SizedBox.expand(),
        ),

        // Right Content Column over Cream Background Area
        Expanded(
          flex: 10,
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const BrandLogo(),
                  const SizedBox(height: 16),
                  LoginCard(
                    onForgotPasswordPressed: () {
                      if (context.mounted) {
                        context.push(AppRouter.forgotPassword);
                      }
                    },
                    onLoginSuccess: () {
                      if (context.mounted) {
                        context.go(AppRouter.businessSelection);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileContent(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const BrandLogo(),
            const SizedBox(height: 16),
            LoginCard(
              onForgotPasswordPressed: () {
                if (context.mounted) {
                  context.push(AppRouter.forgotPassword);
                }
              },
              onLoginSuccess: () {
                if (context.mounted) {
                  context.go(AppRouter.businessSelection);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
