import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../models/invoice_model.dart';
import '../providers/billing_provider.dart';
import '../widgets/billing_header.dart';
import '../widgets/billing_summary_section.dart';
import '../widgets/invoice_mobile_card.dart';
import '../widgets/invoice_pagination.dart';
import '../widgets/invoice_search_filter.dart';
import '../widgets/invoice_table.dart';
import 'invoice_details_screen.dart';
import 'invoice_print_screen.dart';
import 'invoice_settings_screen.dart';

enum BillingViewMode { list, details, print, settings }

class BillingScreen extends StatefulWidget {
  const BillingScreen({super.key});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  BillingViewMode _viewMode = BillingViewMode.list;
  InvoiceModel? _selectedInvoice;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<BillingProvider>(context, listen: false).fetchInvoices();
      }
    });
  }

  void _openDetails(InvoiceModel invoice) {
    setState(() {
      _selectedInvoice = invoice;
      _viewMode = BillingViewMode.details;
    });
  }

  void _openPrint(InvoiceModel invoice) {
    setState(() {
      _selectedInvoice = invoice;
      _viewMode = BillingViewMode.print;
    });
  }

  void _openSettings() {
    setState(() {
      _viewMode = BillingViewMode.settings;
    });
  }

  void _backToList() {
    setState(() {
      _selectedInvoice = null;
      _viewMode = BillingViewMode.list;
    });
  }

  Future<void> _confirmCancelInvoice(BuildContext context, BillingProvider provider, InvoiceModel invoice) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Cancel Invoice ${invoice.invoiceNumber}', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to cancel invoice ${invoice.invoiceNumber}? This action cannot be undone.', style: GoogleFonts.poppins(fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Keep Invoice', style: GoogleFonts.poppins(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: Text('Cancel Invoice', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await provider.cancelInvoice(invoice.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Invoice ${invoice.invoiceNumber} has been cancelled.')),
        );
      }
    }
  }

  Widget _buildMainView(BuildContext context) {
    return Consumer<BillingProvider>(
      builder: (context, provider, child) {
        final isMobile = ResponsiveHelper.isMobile(context);
        final invoiceList = provider.paginatedInvoices;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Area
              BillingHeader(
                onCreateInvoicePressed: () {
                  context.go('/jewellery/sales');
                },
                onExportPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Exporting Invoices Register to CSV/Excel...')),
                  );
                },
                onSettingsPressed: _openSettings,
              ),
              const SizedBox(height: 20),

              // 2. Summary KPI Cards
              const BillingSummarySection(),
              const SizedBox(height: 24),

              // 3. Search & Filter Section
              const InvoiceSearchFilter(),
              const SizedBox(height: 20),

              // 4. Invoice Table or Mobile Cards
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
                  children: [
                    if (invoiceList.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            const Icon(Icons.receipt_long, size: 48, color: AppColors.textMuted),
                            const SizedBox(height: 12),
                            Text('No invoice records found', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                            const SizedBox(height: 4),
                            Text('Try clearing filters or search for another invoice number.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                          ],
                        ),
                      )
                    else if (isMobile)
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: invoiceList.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (ctx, idx) => InvoiceMobileCard(
                          invoice: invoiceList[idx],
                          onTap: () => _openDetails(invoiceList[idx]),
                        ),
                      )
                    else
                      InvoiceTable(
                        invoices: invoiceList,
                        onView: (inv) => _openDetails(inv),
                        onPrint: (inv) => _openPrint(inv),
                        onDownloadPdf: (inv) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Downloading Invoice PDF for ${inv.invoiceNumber}...')),
                          );
                        },
                        onCancel: (inv) => _confirmCancelInvoice(context, provider, inv),
                      ),
                    const Divider(height: 24, color: AppColors.borderColor),
                    const InvoicePagination(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<BillingProvider>(
      builder: (context, provider, child) {
        if (_viewMode == BillingViewMode.details && _selectedInvoice != null) {
          return InvoiceDetailsScreen(
            invoice: _selectedInvoice!,
            onBack: _backToList,
            onPrint: () => _openPrint(_selectedInvoice!),
            onDownloadPdf: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Downloading Invoice PDF for ${_selectedInvoice!.invoiceNumber}...')),
              );
            },
          );
        }

        if (_viewMode == BillingViewMode.print && _selectedInvoice != null) {
          return InvoicePrintScreen(
            invoice: _selectedInvoice!,
            onBack: () {
              setState(() {
                _viewMode = BillingViewMode.details;
              });
            },
          );
        }

        if (_viewMode == BillingViewMode.settings) {
          return InvoiceSettingsScreen(onBack: _backToList);
        }

        return _buildMainView(context);
      },
    );
  }
}
