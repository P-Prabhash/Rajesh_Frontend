import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/suppliers_provider.dart';
import 'supplier_summary_card.dart';

class SupplierSummarySection extends StatelessWidget {
  const SupplierSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SuppliersProvider>(
      builder: (context, provider, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            int crossAxisCount = 4;
            if (width < 600) {
              crossAxisCount = 1;
            } else if (width < 1100) {
              crossAxisCount = 2;
            }

            return GridView.count(
              crossAxisCount: crossAxisCount,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: width < 600 ? 2.2 : (width < 1100 ? 1.8 : 1.7),
              children: [
                SupplierSummaryCard(
                  title: 'TOTAL SUPPLIERS',
                  value: '${provider.totalSuppliersCount}',
                  icon: Icons.people_outline,
                  description: 'Registered bullion & stock suppliers',
                ),
                SupplierSummaryCard(
                  title: 'ACTIVE SUPPLIERS',
                  value: '${provider.activeSuppliersCount}',
                  icon: Icons.person_outline,
                  description: 'Currently active suppliers',
                ),
                SupplierSummaryCard(
                  title: 'TOTAL PURCHASES',
                  value: '₹ ${provider.totalPurchasesAmount.toStringAsFixed(2)}',
                  icon: Icons.shopping_cart_outlined,
                  description: 'Total purchase expenditure',
                ),
                SupplierSummaryCard(
                  title: 'OUTSTANDING PAYMENTS',
                  value: '₹ ${provider.outstandingBalanceTotal.toStringAsFixed(2)}',
                  icon: Icons.currency_rupee,
                  description: 'Pending supplier balance payable',
                ),
              ],
            );
          },
        );
      },
    );
  }
}
