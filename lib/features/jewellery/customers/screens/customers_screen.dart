import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../models/customer_model.dart';
import '../providers/customers_provider.dart';
import '../widgets/customer_header.dart';
import '../widgets/customer_mobile_card.dart';
import '../widgets/customer_pagination.dart';
import '../widgets/customer_search_filter.dart';
import '../widgets/customer_summary_section.dart';
import '../widgets/customer_table.dart';
import 'add_customer_screen.dart';
import 'customer_details_screen.dart';

enum CustomerViewMode { list, add, edit, details }

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  CustomerViewMode _viewMode = CustomerViewMode.list;
  CustomerModel? _selectedCustomer;

  void _openAddCustomer() {
    setState(() {
      _selectedCustomer = null;
      _viewMode = CustomerViewMode.add;
    });
  }

  void _openEditCustomer(CustomerModel customer) {
    setState(() {
      _selectedCustomer = customer;
      _viewMode = CustomerViewMode.edit;
    });
  }

  void _openCustomerDetails(CustomerModel customer) {
    setState(() {
      _selectedCustomer = customer;
      _viewMode = CustomerViewMode.details;
    });
  }

  void _backToList() {
    setState(() {
      _selectedCustomer = null;
      _viewMode = CustomerViewMode.list;
    });
  }

  Future<void> _confirmDeactivate(BuildContext context, CustomersProvider provider, CustomerModel customer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Deactivate Customer', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to deactivate ${customer.customerName}? Historical sales and payment records will be preserved.', style: GoogleFonts.poppins(fontSize: 13)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Cancel', style: GoogleFonts.poppins(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: Text('Deactivate', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await provider.deactivateCustomer(customer.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Customer ${customer.customerName} set to Inactive.')),
        );
      }
    }
  }

  Widget _buildMainView(BuildContext context) {
    return Consumer<CustomersProvider>(
      builder: (context, provider, child) {
        final isMobile = ResponsiveHelper.isMobile(context);
        final customersList = provider.paginatedCustomers;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Area
              CustomerHeader(
                onAddCustomerPressed: _openAddCustomer,
                onExportPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Exporting Customer Directory to CSV/Excel...')),
                  );
                },
              ),
              const SizedBox(height: 20),

              // 2. Summary KPI Cards
              const CustomerSummarySection(),
              const SizedBox(height: 24),

              // 3. Search & Filter Section
              const CustomerSearchFilter(),
              const SizedBox(height: 20),

              // 4. Customer Directory Table or Mobile Cards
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
                    if (customersList.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            const Icon(Icons.people_outline, size: 48, color: AppColors.textMuted),
                            const SizedBox(height: 12),
                            Text('No customer records found', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                            const SizedBox(height: 4),
                            Text('Try clearing filters or search for another customer.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                          ],
                        ),
                      )
                    else if (isMobile)
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: customersList.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (ctx, idx) => CustomerMobileCard(
                          customer: customersList[idx],
                          onTap: () => _openCustomerDetails(customersList[idx]),
                        ),
                      )
                    else
                      CustomerTable(
                        customers: customersList,
                        onView: (c) => _openCustomerDetails(c),
                        onEdit: (c) => _openEditCustomer(c),
                        onDeactivate: (c) => _confirmDeactivate(context, provider, c),
                      ),
                    const Divider(height: 24, color: AppColors.borderColor),
                    const CustomerPagination(),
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
    return ChangeNotifierProvider(
      create: (_) => CustomersProvider(),
      child: Consumer<CustomersProvider>(
        builder: (context, provider, child) {
          if (_viewMode == CustomerViewMode.add) {
            return AddCustomerScreen(onBack: _backToList);
          }

          if (_viewMode == CustomerViewMode.edit && _selectedCustomer != null) {
            return AddCustomerScreen(
              customerToEdit: _selectedCustomer,
              onBack: _backToList,
            );
          }

          if (_viewMode == CustomerViewMode.details && _selectedCustomer != null) {
            return CustomerDetailsScreen(
              customer: _selectedCustomer!,
              onBack: _backToList,
              onEdit: () => _openEditCustomer(_selectedCustomer!),
            );
          }

          return _buildMainView(context);
        },
      ),
    );
  }
}
