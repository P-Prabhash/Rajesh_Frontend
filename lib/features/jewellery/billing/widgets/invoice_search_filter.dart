import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/billing_provider.dart';

class InvoiceSearchFilter extends StatelessWidget {
  final VoidCallback? onExport;

  const InvoiceSearchFilter({
    super.key,
    this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<BillingProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderColor, width: 1.2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Search Input
              SizedBox(
                height: 42,
                child: TextField(
                  onChanged: (val) => provider.setSearchQuery(val),
                  onSubmitted: (val) => provider.setSearchQuery(val),
                  style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Search by invoice number, customer name or mobile number...',
                    hintStyle: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textMuted),
                    prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.textMuted),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.borderColor, width: 1.2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: AppColors.primary, width: 1.8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Filters Row
              Wrap(
                spacing: 12,
                runSpacing: 10,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _buildDropdown(
                    label: 'Date Range',
                    value: provider.dateFilter,
                    items: ['All', 'Today', 'This Week', 'This Month', 'This Year'],
                    onChanged: (val) => provider.setDateFilter(val),
                  ),
                  _buildDropdown(
                    label: 'Invoice Status',
                    value: provider.invoiceStatusFilter,
                    items: ['All', 'Confirmed', 'Cancelled'],
                    onChanged: (val) => provider.setInvoiceStatusFilter(val),
                  ),
                  _buildDropdown(
                    label: 'Payment Status',
                    value: provider.paymentStatusFilter,
                    items: ['All', 'Paid', 'Partial', 'Pending'],
                    onChanged: (val) => provider.setPaymentStatusFilter(val),
                  ),
                  _buildDropdown(
                    label: 'Payment Mode',
                    value: provider.paymentModeFilter,
                    items: ['All', 'Cash', 'UPI', 'Card', 'Bank Transfer'],
                    onChanged: (val) => provider.setPaymentModeFilter(val),
                  ),

                  // Action Buttons
                  ElevatedButton.icon(
                    onPressed: () => provider.fetchInvoices(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    icon: const Icon(Icons.search, size: 16, color: Colors.white),
                    label: Text(
                      'Search',
                      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),

                  TextButton.icon(
                    onPressed: () => provider.resetFilters(),
                    icon: const Icon(Icons.rotate_left, size: 16, color: AppColors.primary),
                    label: Text(
                      'Reset',
                      style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary, size: 18),
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
          onChanged: (val) {
            if (val != null) onChanged(val);
          },
          items: items
              .map((item) => DropdownMenuItem(
                    value: item,
                    child: Text(item == 'All' ? 'All $label' : item),
                  ))
              .toList(),
        ),
      ),
    );
  }
}
