import 'package:flutter/material.dart';
import '../../../core/constants/asset_constants.dart';
import 'business_card.dart';

class PawnCard extends StatelessWidget {
  final VoidCallback onTap;

  const PawnCard({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BusinessCard(
      title: 'Rajesh Pawn',
      description: 'Pawn Loan Management System',
      buttonText: 'Open Pawn Panel',
      iconSvgPath: AssetConstants.pawnIcon,
      onTap: onTap,
    );
  }
}
