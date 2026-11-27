import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/asset_constants.dart';
import '../../../core/theme/app_colors.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Top Diamond + Arch + Laurel Header Composition
        Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children: [
            // Gold Arch Curve over Logo
            CustomPaint(
              size: const Size(220, 42),
              painter: HeaderGoldArchPainter(),
            ),

            // Top Diamond Icon
            Positioned(
              top: -8,
              child: Container(
                padding: const EdgeInsets.all(4),
                child: SvgPicture.asset(
                  AssetConstants.diamondSvg,
                  width: 24,
                  height: 24,
                ),
              ),
            ),

            // Brand Title & Laurel Leaves Row
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Left Laurel Wreath
                  SvgPicture.asset(
                    AssetConstants.laurelLeftSvg,
                    width: 32,
                    height: 48,
                  ),
                  const SizedBox(width: 8),

                  // Brand Text Stack ("Rajesh" + "Gold & Pawn")
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Rajesh',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF241A16),
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 20,
                            height: 1.5,
                            color: AppColors.primary,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Text(
                              'Gold & Pawn',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF241A16),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          Container(
                            width: 20,
                            height: 1.5,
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
                    width: 32,
                    height: 48,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class HeaderGoldArchPainter extends CustomPainter {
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
      ..strokeWidth = 2.0;

    final path = Path();
    path.moveTo(10, size.height);
    path.quadraticBezierTo(size.width / 2, -10, size.width - 10, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
