import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/customers_provider.dart';

class CustomerSearchFilter extends StatefulWidget {
  final VoidCallback? onExport;

  const CustomerSearchFilter({
    super.key,
    this.onExport,
  });

  @override
  State<CustomerSearchFilter> createState() => _CustomerSearchFilterState();
}

class _CustomerSearchFilterState extends State<CustomerSearchFilter> {
  String _loanStatusFilter = 'All Loans';

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomersProvider>(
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
                    hintText: 'Search by Name / Mobile / Aadhaar / Customer ID...',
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
                    label: 'Status',
                    value: provider.statusFilter,
                    items: ['All', 'Active', 'Inactive'],
                    onChanged: (val) => provider.setStatusFilter(val),
                  ),
                  _buildDropdown(
                    label: 'Loan Status',
                    value: _loanStatusFilter,
                    items: ['All Loans', 'Active Loans', 'Closed Loans', 'Overdue Loans'],
                    onChanged: (val) => setState(() => _loanStatusFilter = val),
                  ),
                  _buildDropdown(
                    label: 'City',
                    value: provider.cityFilter,
                    items: ['All', 'Bengaluru', 'Mysuru', 'Mangaluru', 'Chennai'],
                    onChanged: (val) => provider.setCityFilter(val),
                  ),

                  // Action Buttons
                  ElevatedButton.icon(
                    onPressed: () => provider.fetchCustomers(),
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
                    onPressed: () {
                      provider.resetFilters();
                      setState(() => _loanStatusFilter = 'All Loans');
                    },
                    icon: const Icon(Icons.rotate_left, size: 16, color: AppColors.primary),
                    label: Text(
                      'Reset Filters',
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
