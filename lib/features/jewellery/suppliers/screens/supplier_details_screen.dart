import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/supplier_model.dart';
import '../widgets/supplier_details_header.dart';
import '../widgets/supplier_details_tabs.dart';

class SupplierDetailsScreen extends StatelessWidget {
  final SupplierModel supplier;
  final VoidCallback onBack;
  final VoidCallback onEdit;

  const SupplierDetailsScreen({
    super.key,
    required this.supplier,
    required this.onBack,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SupplierDetailsHeader(
            supplier: supplier,
            onBack: onBack,
            onEdit: onEdit,
            onViewPurchases: () {
              context.go('/jewellery/purchases');
            },
          ),
          const SizedBox(height: 20),
          SupplierDetailsTabs(supplier: supplier),
        ],
      ),
    );
  }
}
