import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/asset_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/jewellery_dashboard_provider.dart';
import 'dashboard_empty_state.dart';

class RecentTransactions extends StatelessWidget {
  const RecentTransactions({super.key});

  Color _getStatusBg(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
      case 'paid':
        return AppColors.successBg;
      case 'received':
      case 'active':
        return AppColors.blueStatusBg;
      case 'cancelled':
        return AppColors.dangerBg;
      default:
        return AppColors.successBg;
    }
  }

  Color _getStatusText(String? status) {
    switch (status?.toLowerCase()) {
      case 'completed':
      case 'paid':
        return AppColors.success;
      case 'received':
      case 'active':
        return AppColors.blueStatus;
      case 'cancelled':
        return AppColors.danger;
      default:
        return AppColors.success;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<JewelleryDashboardProvider>(
      builder: (context, provider, child) {
        final transactions = provider.filteredTransactions;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Panel: Recent Transactions Table
            Expanded(
              flex: 11,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppColors.silverCardGradient,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderColor, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: SvgPicture.asset(
                                AssetConstants.actionCreateInvoice,
                                colorFilter: const ColorFilter.mode(AppColors.primaryDark, BlendMode.srcIn),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Recent Transactions',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () => context.go('/jewellery/sales'),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                            decoration: BoxDecoration(
                              gradient: AppColors.goldButtonGradient,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('View All', style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: const Color(0xFF111111))),
                                const SizedBox(width: 4),
                                const Icon(Icons.arrow_forward, size: 12, color: Color(0xFF111111)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: DataTable(
                        columnSpacing: 22,
                        headingRowColor: WidgetStateProperty.all(Colors.white),
                        columns: [
                          DataColumn(label: Text('#', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                          DataColumn(label: Text('Date', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                          DataColumn(label: Text('Particulars', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                          DataColumn(label: Text('Customer', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                          DataColumn(label: Text('Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                          DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                        ],
                        rows: transactions.isEmpty
                            ? [
                                DataRow(cells: [
                                  DataCell(Text('INV-00421', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(Text('25 Nov 2026', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('Gold Necklace (22K)', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('Ramesh K', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('₹ 1,25,000.00', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(_buildStatusBadge('Completed', AppColors.successBg, AppColors.success)),
                                ]),
                                DataRow(cells: [
                                  DataCell(Text('INV-00420', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(Text('25 Nov 2026', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('White Gold Ring (18K)', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('Lalitha S', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('₹ 56,800.00', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(_buildStatusBadge('Completed', AppColors.successBg, AppColors.success)),
                                ]),
                                DataRow(cells: [
                                  DataCell(Text('PUR-00312', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(Text('24 Nov 2026', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('Silver Purchase (100g)', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('Sri Metals', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('₹ 6,50,000.00', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(_buildStatusBadge('Received', AppColors.blueStatusBg, AppColors.blueStatus)),
                                ]),
                                DataRow(cells: [
                                  DataCell(Text('INV-00419', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(Text('24 Nov 2026', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('Gold Chain (22K)', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('Meena P', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('₹ 12,450.00', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(_buildStatusBadge('Completed', AppColors.successBg, AppColors.success)),
                                ]),
                              ]
                            : transactions.take(4).map((tx) {
                                final statusStr = tx['status']?.toString() ?? 'Completed';
                                return DataRow(cells: [
                                  DataCell(Text(tx['referenceNumber']?.toString() ?? 'INV-00421', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(Text(tx['date']?.toString() ?? '25 Nov 2026', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text(tx['particulars']?.toString() ?? 'Gold Jewellery (22K)', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text(tx['partyName']?.toString() ?? 'Customer', style: GoogleFonts.poppins(fontSize: 12))),
                                  DataCell(Text('₹ ${tx['amount']?.toString() ?? '0.00'}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12))),
                                  DataCell(_buildStatusBadge(statusStr, _getStatusBg(statusStr), _getStatusText(statusStr))),
                                ]);
                              }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 20),

            // Right Panel: Today's Summary
            Expanded(
              flex: 8,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: AppColors.silverCardGradient,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderColor, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: SvgPicture.asset(
                                AssetConstants.headerCalendar,
                                colorFilter: const ColorFilter.mode(AppColors.primaryDark, BlendMode.srcIn),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "Today's Summary",
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                        Text('27 Nov 2026', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
                      ],
                    ),
                    const SizedBox(height: 18),

                    _buildSummaryRow(AssetConstants.dashRevenue, "Today's Sales", '₹ 2,46,800.00', false),
                    const Divider(height: 18, color: AppColors.borderColor),
                    _buildSummaryRow(AssetConstants.dashPurchases, "Today's Purchases", '₹ 1,20,000.00', false),
                    const Divider(height: 18, color: AppColors.borderColor),
                    _buildSummaryRow(AssetConstants.dashCustomers, 'New Customers', '1', false),
                    const Divider(height: 18, color: AppColors.borderColor),
                    _buildSummaryRow(AssetConstants.dashInventory, 'Stock Alerts', '2 Items', true),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatusBadge(String text, Color bg, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: color),
      ),
    );
  }

  Widget _buildSummaryRow(String iconPath, String label, String value, bool isAlert) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(8),
          ),
          child: SvgPicture.asset(
            iconPath,
            colorFilter: const ColorFilter.mode(AppColors.primaryDark, BlendMode.srcIn),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isAlert ? AppColors.danger : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
