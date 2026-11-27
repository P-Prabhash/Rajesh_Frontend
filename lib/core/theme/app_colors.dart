import 'package:flutter/material.dart';

class AppColors {
  // Gold Tokens (Section 8 Variables)
  static const Color primaryGold = Color(0xFFD6A12A);
  static const Color lightGold = Color(0xFFF5D77A);
  static const Color darkGold = Color(0xFFA87512);

  static const Color primary = Color(0xFFD6A12A);
  static const Color primaryDark = Color(0xFFA87512);
  static const Color primaryLight = Color(0xFFFFF4D0);
  static const Color secondary = Color(0xFFB8860B);
  static const Color accent = Color(0xFFD6A12A);

  // Silver Tokens
  static const Color silverLight = Color(0xFFF5F6F8);
  static const Color silverMid = Color(0xFFF4F6F9);
  static const Color silverMedium = Color(0xFFE8EAEE);
  static const Color silverDark = Color(0xFFD1D5DC);
  static const Color borderColor = Color(0xFFD1D5DC);

  // Background Tokens (Section 8: Pure White Topbar & Body)
  static const Color topbarBg = Color(0xFFFFFFFF);
  static const Color bodyBg = Color(0xFFFFFFFF);
  static const Color mainBackground = Color(0xFFFFFFFF);
  static const Color creamBackground = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFF5F6F8);
  static const Color sidebarBackground = Color(0xFFD6A12A);
  static const Color topbarBackground = Color(0xFFFFFFFF);

  // Text Tokens
  static const Color textPrimary = Color(0xFF111111);
  static const Color textSecondary = Color(0xFF555555);
  static const Color textMuted = Color(0xFF777777);
  static const Color textLight = Color(0xFFFFFFFF);

  // Hover & Active Tokens
  static const Color hoverColor = Color(0xFFB8860B);
  static const Color activeColor = Color(0xFFA87512);

  // Backward Compatibility Maroon Aliases
  static const Color primaryMaroon = Color(0xFF800020);
  static const Color deepMaroon = Color(0xFF570015);
  static const Color sidebarMaroon = Color(0xFF570015);

  // Status Colors
  static const Color success = Color(0xFF19BD8E);
  static const Color successBg = Color(0xFFD1FAE5);
  static const Color danger = Color(0xFFD94343);
  static const Color dangerBg = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFFD6A12A);
  static const Color info = Color(0xFFA87512);
  static const Color blueStatus = Color(0xFF2563EB);
  static const Color blueStatusBg = Color(0xFFDBEAFE);

  // Gradients
  static const LinearGradient goldGradient = LinearGradient(
    colors: [
      Color(0xFFF5D77A),
      Color(0xFFD6A12A),
      Color(0xFFA87512),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldButtonGradient = LinearGradient(
    colors: [
      Color(0xFFD6A12A),
      Color(0xFFA87512),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient metallicGoldSidebar = LinearGradient(
    colors: [
      Color(0xFFF5D77A),
      Color(0xFFD6A12A),
      Color(0xFFA87512),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient sidebarGoldGradient = LinearGradient(
    colors: [
      Color(0xFFF5D77A),
      Color(0xFFD6A12A),
      Color(0xFFA87512),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient activePillGradient = LinearGradient(
    colors: [
      Color(0xFFFFF8DF),
      Color(0xFFFFE898),
      Color(0xFFFFD54F),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient silverCardGradient = LinearGradient(
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF5F6F8),
      Color(0xFFE5E8ED),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient backgroundIvoryGradient = LinearGradient(
    colors: [
      Color(0xFFFFFFFF),
      Color(0xFFF5F6F8),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
