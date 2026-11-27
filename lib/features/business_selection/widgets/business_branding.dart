import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/asset_constants.dart';
import '../../../core/theme/app_colors.dart';

class BusinessBranding extends StatelessWidget {
  const BusinessBranding({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Brand Logo Emblem Composition
        Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            // Gold Arch Curve over Logo
            CustomPaint(
              size: const Size(200, 38),
              painter: BrandingGoldArchPainter(),
            ),

            // Top Diamond Icon
            Positioned(
              top: -8,
              child: SvgPicture.asset(
                AssetConstants.diamondSvg,
                width: 22,
                height: 22,
              ),
            ),

            // Brand Title & Laurel Leaves Row
            Padding(
              padding: const EdgeInsets.only(top: 18.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Left Laurel Wreath
                  SvgPicture.asset(
                    AssetConstants.laurelLeftSvg,
                    width: 28,
                    height: 42,
                  ),
                  const SizedBox(width: 8),

                  // Brand Text Stack
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Rajesh',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF241A16),
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 16,
                            height: 1.2,
                            color: AppColors.primary,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              'Gold & Pawn',
                              style: GoogleFonts.poppins(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF241A16),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          Container(
                            width: 16,
                            height: 1.2,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),

                  // Right Laurel Wreath
                  SvgPicture.asset(
                    AssetConstants.laurelRightSvg,
                    width: 28,
                    height: 42,
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // SELECT YOUR BUSINESS Heading
        Text(
          'SELECT YOUR BUSINESS',
          textAlign: TextAlign.center,
          style: GoogleFonts.playfairDisplay(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF4B2C17),
            letterSpacing: 2.0,
          ),
        ),
        const SizedBox(height: 6),

        // Decorative Diamond Ornament Line
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 45,
              height: 1.2,
              color: const Color(0xFFD4AF37),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: SvgPicture.asset(
                AssetConstants.diamondSvg,
                width: 10,
                height: 10,
              ),
            ),
            Container(
              width: 45,
              height: 1.2,
              color: const Color(0xFFD4AF37),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Subtitle
        Text(
          'Choose an enterprise management module to proceed',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 13.5,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF6F6258),
          ),
        ),
      ],
    );
  }
}

class BrandingGoldArchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFFF8E8C5),
          Color(0xFFC58A16),
          Color(0xFF96620A),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;

    final path = Path();
    path.moveTo(10, size.height);
    path.quadraticBezierTo(size.width / 2, -10, size.width - 10, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
