import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/report_exporter.dart';
import '../providers/reports_provider.dart';
import '../widgets/report_chart_section.dart';
import '../widgets/report_data_table.dart';
import '../widgets/report_filter_panel.dart';
import '../widgets/report_pagination.dart';

class ReportDetailScreen extends StatelessWidget {
  final String categoryTitle;
  final String reportName;
  final VoidCallback onBack;

  const ReportDetailScreen({
    super.key,
    required this.categoryTitle,
    required this.reportName,
    required this.onBack,
  });

  void _exportCsv(BuildContext context, ReportsProvider provider) {
    final items = provider.filteredReportItems;
    final headers = ['Date', 'Code / Ref', 'Title / Item', 'Party / Name', 'Metal', 'Weight (g)', 'Amount (₹)', 'Status'];
    final rows = items.map((i) => [
      i.date,
      i.code,
      i.title,
      i.partyName,
      i.metalType,
      i.weightGrams.toStringAsFixed(2),
      i.totalAmount.toStringAsFixed(2),
      i.paymentStatus,
    ]).toList();

    ReportExporter.exportToCsv(
      reportTitle: reportName,
      headers: headers,
      rows: rows,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Downloading $reportName CSV spreadsheet...'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _printOrExportPdf(BuildContext context, ReportsProvider provider) {
    final items = provider.filteredReportItems;
    final headers = ['Date', 'Reference', 'Description / Item', 'Party Name', 'Metal', 'Weight (g)', 'Total (₹)', 'Status'];
    final rows = items.map((i) => [
      i.date,
      i.code,
      i.title,
      i.partyName,
      i.metalType,
      '${i.weightGrams.toStringAsFixed(2)} g',
      '₹ ${i.totalAmount.toStringAsFixed(2)}',
      i.paymentStatus,
    ]).toList();

    ReportExporter.printOrExportPdf(
      reportTitle: reportName,
      period: '${provider.fromDate} to ${provider.toDate}',
      headers: headers,
      rows: rows,
      totalAmount: provider.filteredTotalAmount,
      totalWeight: provider.filteredTotalWeight,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening $reportName printable PDF window...'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ReportsProvider>(
      builder: (context, provider, child) {
        final itemsList = provider.paginatedReportItems;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header & Export Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                        onPressed: onBack,
                        tooltip: 'Back to Reports Dashboard',
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            reportName,
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            'Category: $categoryTitle | Period: ${provider.fromDate} to ${provider.toDate}',
                            style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _printOrExportPdf(context, provider),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.borderColor, width: 1.2),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        ),
                        icon: const Icon(Icons.print, size: 16, color: AppColors.primary),
                        label: Text(
                          'Print',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark, fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: () => _exportCsv(context, provider),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.borderColor, width: 1.2),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        ),
                        icon: const Icon(Icons.table_chart_outlined, size: 16, color: AppColors.primary),
                        label: Text(
                          'Excel / CSV',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark, fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: () => _printOrExportPdf(context, provider),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        ),
                        icon: const Icon(Icons.picture_as_pdf_outlined, size: 16, color: Colors.white),
                        label: Text(
                          'Export PDF',
                          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Filter Panel
              ReportFilterPanel(
                onApply: () => provider.fetchReportData(),
              ),
              const SizedBox(height: 20),

              // Chart Trend Section
              const ReportChartSection(),
              const SizedBox(height: 20),

              // Report Statement Data Table
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.borderColor, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.secondary.withValues(alpha: 0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Statement Entries',
                          style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.sidebarBackground,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.borderColor),
                          ),
                          child: Text(
                            'Filtered Total: ₹ ${provider.filteredTotalAmount.toStringAsFixed(2)} | Wt: ${provider.filteredTotalWeight.toStringAsFixed(2)} g',
                            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryDark),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (itemsList.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Center(
                          child: Text(
                            'No report entries found for selected filters.',
                            style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
                          ),
                        ),
                      )
                    else
                      ReportDataTable(
                        items: itemsList,
                        sortColumn: provider.sortColumn,
                        sortAscending: provider.sortAscending,
                        onSort: (col) => provider.sortBy(col),
                      ),
                    const Divider(height: 24, color: AppColors.borderColor),
                    const ReportPagination(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
