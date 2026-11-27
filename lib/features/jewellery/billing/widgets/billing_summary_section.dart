import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/billing_provider.dart';
import 'billing_summary_card.dart';

class BillingSummarySection extends StatelessWidget {
  const BillingSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BillingProvider>(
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

            return GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                mainAxisExtent: 150,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                BillingSummaryCard(
                  title: 'TOTAL INVOICES',
                  value: '${provider.totalInvoicesCount}',
                  icon: Icons.receipt_outlined,
                  description: 'Total invoices generated',
                ),
                BillingSummaryCard(
                  title: "TODAY'S INVOICES",
                  value: '${provider.todayInvoicesCount}',
                  icon: Icons.calendar_today_outlined,
                  description: 'Invoices generated today',
                ),
                BillingSummaryCard(
                  title: 'TOTAL BILLING AMOUNT',
                  value: '₹ ${provider.totalBillingAmount.toStringAsFixed(2)}',
                  icon: Icons.currency_rupee,
                  description: 'Total billing revenue',
                ),
                BillingSummaryCard(
                  title: 'PENDING AMOUNT',
                  value: '₹ ${provider.pendingAmountTotal.toStringAsFixed(2)}',
                  icon: Icons.account_balance_wallet_outlined,
                  description: 'Outstanding invoice balance',
                ),
              ],
            );
          },
        );
      },
    );
  }
}
