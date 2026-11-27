import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/report_model.dart';
import '../providers/reports_provider.dart';
import 'report_category_card.dart';

class ReportCategorySection extends StatelessWidget {
  final Function(String category, String report) onSelectReport;

  const ReportCategorySection({
    super.key,
    required this.onSelectReport,
  });

  static const List<ReportCategoryGroup> groups = [
    ReportCategoryGroup(
      id: 'Sales',
      title: 'Sales Reports',
      description: 'Daily, weekly, monthly sales & returns',
      icon: Icons.receipt_long_outlined,
      reports: [
        'Daily Sales Report',
        'Weekly Sales Report',
        'Monthly Sales Report',
        'Date-wise Sales Report',
        'Customer-wise Sales Report',
        'Product-wise Sales Report',
        'Sales Return Report',
      ],
    ),
    ReportCategoryGroup(
      id: 'Purchase',
      title: 'Purchase Reports',
      description: 'Supplier purchases, bullion & returns',
      icon: Icons.shopping_bag_outlined,
      reports: [
        'Daily Purchase Report',
        'Weekly Purchase Report',
        'Monthly Purchase Report',
        'Supplier-wise Purchase Report',
        'Purchase Return Report',
      ],
    ),
    ReportCategoryGroup(
      id: 'Inventory',
      title: 'Inventory Reports',
      description: 'Gold/silver stock, valuation & movement',
      icon: Icons.diamond_outlined,
      reports: [
        'Current Stock Report',
        'Product-wise Stock Report',
        'Category-wise Stock Report',
        'Low Stock Report',
        'Stock Movement Report',
        'Gold and Silver Stock Report',
      ],
    ),
    ReportCategoryGroup(
      id: 'Customer',
      title: 'Customer Reports',
      description: 'Directory, transactions & outstanding',
      icon: Icons.people_outline,
      reports: [
        'Customer List Report',
        'Customer Transaction Report',
        'Customer Outstanding Report',
        'Customer-wise Sales Report',
      ],
    ),
    ReportCategoryGroup(
      id: 'Supplier',
      title: 'Supplier Reports',
      description: 'Supplier directory & purchase ledgers',
      icon: Icons.business_outlined,
      reports: [
        'Supplier List Report',
        'Supplier Transaction Report',
        'Supplier Outstanding Report',
        'Supplier-wise Purchase Report',
      ],
    ),
    ReportCategoryGroup(
      id: 'Financial',
      title: 'Financial Reports',
      description: 'Cash flow, collections & Profit/Loss',
      icon: Icons.account_balance_outlined,
      reports: [
        'Daily Collection Report',
        'Payment Mode Report',
        'Outstanding Report',
        'Profit and Loss Report',
        'Cash Flow Report',
      ],
    ),
    ReportCategoryGroup(
      id: 'Billing',
      title: 'Billing Reports',
      description: 'Invoices, cancellations & tax details',
      icon: Icons.receipt_outlined,
      reports: [
        'Invoice Report',
        'Cancelled Invoice Report',
        'Payment Status Report',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<ReportsProvider>(
      builder: (context, provider, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;

            if (width < 900) {
              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: groups.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (ctx, idx) {
                  final group = groups[idx];
                  final isSelected = provider.selectedCategory == group.id;

                  return ReportCategoryCard(
                    group: group,
                    isSelected: isSelected,
                    onReportSelected: (reportName) {
                      onSelectReport(group.id, reportName);
                    },
                  );
                },
              );
            }

            return Column(
              children: [
                for (int i = 0; i < groups.length; i += 2) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ReportCategoryCard(
                          group: groups[i],
                          isSelected: provider.selectedCategory == groups[i].id,
                          onReportSelected: (reportName) {
                            onSelectReport(groups[i].id, reportName);
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: (i + 1 < groups.length)
                            ? ReportCategoryCard(
                                group: groups[i + 1],
                                isSelected: provider.selectedCategory == groups[i + 1].id,
                                onReportSelected: (reportName) {
                                  onSelectReport(groups[i + 1].id, reportName);
                                },
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                  if (i + 2 < groups.length) const SizedBox(height: 16),
                ],
              ],
            );
          },
        );
      },
    );
  }
}
