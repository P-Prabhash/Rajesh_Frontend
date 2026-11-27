import 'package:flutter/material.dart';

class DecorativeCorner extends CustomPainter {
  final double cornerSize;

  DecorativeCorner({this.cornerSize = 75.0});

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

    // Top-Right Corner Gold Flourish Curve
    final pathTR = Path();
    pathTR.moveTo(size.width - cornerSize, 0);
    pathTR.quadraticBezierTo(
      size.width - (cornerSize * 0.25),
      0,
      size.width,
      cornerSize * 0.7,
    );
    pathTR.lineTo(size.width, 0);
    pathTR.close();
    canvas.drawPath(pathTR, paint);

    // Bottom-Left Corner Gold Flourish Curve
    final pathBL = Path();
    pathBL.moveTo(0, size.height - (cornerSize * 0.7));
    pathBL.quadraticBezierTo(
      cornerSize * 0.25,
      size.height,
      cornerSize,
      size.height,
    );
    pathBL.lineTo(0, size.height);
    pathBL.close();
    canvas.drawPath(pathBL, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
