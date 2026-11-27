import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../providers/auth_provider.dart';
import 'login_button.dart';
import 'password_field.dart';
import 'username_field.dart';

class LoginCard extends StatelessWidget {
  final VoidCallback onForgotPasswordPressed;
  final VoidCallback onLoginSuccess;

  const LoginCard({
    super.key,
    required this.onForgotPasswordPressed,
    required this.onLoginSuccess,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, provider, child) {
        return Container(
          constraints: const BoxConstraints(maxWidth: 440, minHeight: 480),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFFFFDF9),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: const Color(0xFFD4AF37), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF8A5A12).withValues(alpha: 0.15),
                  blurRadius: 28,
                  spreadRadius: 2,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: Stack(
                children: [
                  // Gold Corner Flourishes Painter (Top-Right & Bottom-Left)
                  Positioned.fill(
                    child: CustomPaint(
                      painter: GoldCornerFlourishPainter(),
                    ),
                  ),

                  // Card Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 42),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Title
                        Text(
                          'Login',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF241A16),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Sign in to access your account',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: const Color(0xFF6F6258),
                            fontSize: 13.5,
                          ),
                        ),
                        const SizedBox(height: 28),

                        if (provider.generalError != null) ...[
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.danger.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: AppColors.danger.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: AppColors.danger,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    provider.generalError!,
                                    style: AppTextStyles.errorText.copyWith(fontSize: 11.5),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                        ],

                        UsernameField(
                          key: const ValueKey('username_field'),
                          controller: provider.usernameController,
                          errorText: provider.usernameError,
                          onChanged: (_) => provider.clearErrors(),
                        ),
                        const SizedBox(height: 18),

                        PasswordField(
                          key: const ValueKey('password_field'),
                          controller: provider.passwordController,
                          isPasswordVisible: provider.isPasswordVisible,
                          onToggleVisibility: provider.togglePasswordVisibility,
                          errorText: provider.passwordError,
                          onChanged: (_) => provider.clearErrors(),
                        ),
                        const SizedBox(height: 18),

                        // Remember Me & Forgot Password Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: InkWell(
                                onTap: () => provider.setRememberMe(!provider.rememberMe),
                                borderRadius: BorderRadius.circular(4),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: Checkbox(
                                          value: provider.rememberMe,
                                          onChanged: provider.setRememberMe,
                                          activeColor: const Color(0xFFC58A16),
                                          side: const BorderSide(color: Color(0xFFC58A16), width: 1.5),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          'Remember me',
                                          style: AppTextStyles.bodyMedium.copyWith(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13.5,
                                            color: const Color(0xFF332822),
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            Flexible(
                              child: InkWell(
                                onTap: onForgotPasswordPressed,
                                borderRadius: BorderRadius.circular(4),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 2,
                                    horizontal: 2,
                                  ),
                                  child: Text(
                                    'Forgot Password?',
                                    style: AppTextStyles.linkText.copyWith(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFFC58A16),
                                    ),
                                    textAlign: TextAlign.end,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 28),

                        LoginButton(
                          isLoading: provider.isLoading,
                          onPressed: () async {
                            final success = await provider.login();
                            if (success && context.mounted) {
                              onLoginSuccess();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class GoldCornerFlourishPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFF8E8C5),
          Color(0xFFE4B65D),
          Color(0xFFC58A16),
          Color(0xFF96620A),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    // Top-Right Corner Gold Flourish Wave
    final pathTR = Path();
    pathTR.moveTo(size.width - 85, 0);
    pathTR.quadraticBezierTo(size.width - 20, 0, size.width, 60);
    pathTR.lineTo(size.width, 0);
    pathTR.close();
    canvas.drawPath(pathTR, paint);

    // Bottom-Left Corner Gold Flourish Wave
    final pathBL = Path();
    pathBL.moveTo(0, size.height - 60);
    pathBL.quadraticBezierTo(20, size.height, 85, size.height);
    pathBL.lineTo(0, size.height);
    pathBL.close();
    canvas.drawPath(pathBL, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
