import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../shared/widgets/gold_gradient_button.dart';
import 'decorative_corner.dart';

class BusinessCard extends StatefulWidget {
  final String title;
  final String description;
  final String buttonText;
  final String iconSvgPath;
  final VoidCallback onTap;

  const BusinessCard({
    super.key,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.iconSvgPath,
    required this.onTap,
  });

  @override
  State<BusinessCard> createState() => _BusinessCardState();
}

class _BusinessCardState extends State<BusinessCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        width: 440,
        height: 350,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFDF9),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: _isHovered ? const Color(0xFFC58A16) : const Color(0xFFEBD8B5),
            width: _isHovered ? 2.0 : 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF8A5A12).withValues(alpha: _isHovered ? 0.22 : 0.12),
              blurRadius: _isHovered ? 28 : 16,
              spreadRadius: _isHovered ? 2 : 1,
              offset: Offset(0, _isHovered ? 10 : 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Stack(
            children: [
              // Gold Corner Flourishes Painter
              Positioned.fill(
                child: CustomPaint(
                  painter: DecorativeCorner(cornerSize: 75),
                ),
              ),

              // Card Inner Layout
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 26),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Icon Container
                    Container(
                      width: 100,
                      height: 100,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFFF6E5),
                            Color(0xFFF7D26D),
                            Color(0xFFC58A16),
                            Color(0xFF8A5A12),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF8A5A12).withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: SvgPicture.asset(
                        widget.iconSvgPath,
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),

                    // Title & Description
                    Column(
                      children: [
                        Text(
                          widget.title.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                            color: const Color(0xFF241A16),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.description,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF6F6258),
                          ),
                        ),
                      ],
                    ),

                    // Action Button
                    GoldGradientButton(
                      text: widget.buttonText,
                      onPressed: widget.onTap,
                      height: 46,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
