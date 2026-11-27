import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/reports_provider.dart';
import 'report_summary_card.dart';

class ReportSummarySection extends StatelessWidget {
  const ReportSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ReportsProvider>(
      builder: (context, provider, child) {
        final s = provider.summary;

        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            int crossAxisCount = 6;
            if (width < 650) {
              crossAxisCount = 1;
            } else if (width < 1100) {
              crossAxisCount = 2;
            } else if (width < 1450) {
              crossAxisCount = 3;
            }

            return GridView(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                mainAxisExtent: 150,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ReportSummaryCard(
                  title: 'TOTAL SALES',
                  value: '₹ ${s.totalSales.toStringAsFixed(2)}',
                  icon: Icons.receipt_long_outlined,
                  description: 'Sales revenue generated',
                  accentColor: AppColors.primary,
                ),
                ReportSummaryCard(
                  title: 'TOTAL PURCHASES',
                  value: '₹ ${s.totalPurchases.toStringAsFixed(2)}',
                  icon: Icons.shopping_bag_outlined,
                  description: 'Purchase expenditure',
                  accentColor: const Color(0xFFD97706),
                ),
                ReportSummaryCard(
                  title: 'PAYMENTS RECEIVED',
                  value: '₹ ${s.totalPaymentsReceived.toStringAsFixed(2)}',
                  icon: Icons.payments_outlined,
                  description: 'Total ledger collections',
                  accentColor: AppColors.success,
                ),
                ReportSummaryCard(
                  title: 'OUTSTANDING BAL',
                  value: '₹ ${s.totalOutstandingAmount.toStringAsFixed(2)}',
                  icon: Icons.account_balance_wallet_outlined,
                  description: 'Pending ledger receivables',
                  accentColor: const Color(0xFFDC2626),
                ),
                ReportSummaryCard(
                  title: 'ESTIMATED PROFIT',
                  value: '₹ ${s.totalProfit.toStringAsFixed(2)}',
                  icon: Icons.trending_up,
                  description: 'Gross margin estimate',
                  accentColor: const Color(0xFF10B981),
                ),
                ReportSummaryCard(
                  title: 'AUDIT ENTRIES',
                  value: '${s.totalTransactions}',
                  icon: Icons.swap_horiz_outlined,
                  description: 'Logged audit entries',
                  accentColor: const Color(0xFF6B7280),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
