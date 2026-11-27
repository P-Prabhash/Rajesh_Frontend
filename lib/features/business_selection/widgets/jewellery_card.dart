import 'package:flutter/material.dart';
import '../../../core/constants/asset_constants.dart';
import 'business_card.dart';

class JewelleryCard extends StatelessWidget {
  final VoidCallback onTap;

  const JewelleryCard({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BusinessCard(
      title: 'Rajesh Jewellery',
      description: 'Jewellery Management System',
      buttonText: 'Open Jewellery Panel',
      iconSvgPath: AssetConstants.jewelleryIcon,
      onTap: onTap,
    );
  }
}
