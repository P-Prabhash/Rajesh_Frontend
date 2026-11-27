import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../models/supplier_model.dart';
import '../providers/suppliers_provider.dart';
import '../widgets/supplier_header.dart';
import '../widgets/supplier_mobile_card.dart';
import '../widgets/supplier_pagination.dart';
import '../widgets/supplier_search_filter.dart';
import '../widgets/supplier_summary_section.dart';
import '../widgets/supplier_table.dart';
import 'add_supplier_screen.dart';
import 'supplier_details_screen.dart';

enum SupplierViewMode { list, add, edit, details }

class SuppliersScreen extends StatefulWidget {
  const SuppliersScreen({super.key});

  @override
  State<SuppliersScreen> createState() => _SuppliersScreenState();
}

class _SuppliersScreenState extends State<SuppliersScreen> {
  SupplierViewMode _viewMode = SupplierViewMode.list;
  SupplierModel? _selectedSupplier;

  void _openAddSupplier() {
    setState(() {
      _selectedSupplier = null;
      _viewMode = SupplierViewMode.add;
    });
  }

  void _openEditSupplier(SupplierModel supplier) {
    setState(() {
      _selectedSupplier = supplier;
      _viewMode = SupplierViewMode.edit;
    });
  }

  void _openSupplierDetails(SupplierModel supplier) {
    setState(() {
      _selectedSupplier = supplier;
      _viewMode = SupplierViewMode.details;
    });
  }

  void _backToList() {
    setState(() {
      _selectedSupplier = null;
      _viewMode = SupplierViewMode.list;
    });
  }

  Future<void> _confirmDeactivate(BuildContext context, SuppliersProvider provider, SupplierModel supplier) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Deactivate Supplier', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold)),
        content: Text('Are you sure you want to deactivate ${supplier.supplierName}? Historical purchase and payment records will be preserved.', style: GoogleFonts.poppins(fontSize: 13)),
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
      await provider.deactivateSupplier(supplier.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Supplier ${supplier.supplierName} set to Inactive.')),
        );
      }
    }
  }

  Widget _buildMainView(BuildContext context) {
    return Consumer<SuppliersProvider>(
      builder: (context, provider, child) {
        final isMobile = ResponsiveHelper.isMobile(context);
        final suppliersList = provider.paginatedSuppliers;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Area
              SupplierHeader(
                onAddSupplierPressed: _openAddSupplier,
                onExportPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Exporting Supplier Directory to CSV/Excel...')),
                  );
                },
              ),
              const SizedBox(height: 20),

              // 2. Summary KPI Cards
              const SupplierSummarySection(),
              const SizedBox(height: 24),

              // 3. Search & Filter Section
              const SupplierSearchFilter(),
              const SizedBox(height: 20),

              // 4. Supplier Directory Table or Mobile Cards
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
                    if (suppliersList.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            const Icon(Icons.people_outline, size: 48, color: AppColors.textMuted),
                            const SizedBox(height: 12),
                            Text('No supplier records found', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                            const SizedBox(height: 4),
                            Text('Try clearing filters or search for another supplier.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                          ],
                        ),
                      )
                    else if (isMobile)
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: suppliersList.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (ctx, idx) => SupplierMobileCard(
                          supplier: suppliersList[idx],
                          onTap: () => _openSupplierDetails(suppliersList[idx]),
                        ),
                      )
                    else
                      SupplierTable(
                        suppliers: suppliersList,
                        onView: (s) => _openSupplierDetails(s),
                        onEdit: (s) => _openEditSupplier(s),
                        onDeactivate: (s) => _confirmDeactivate(context, provider, s),
                      ),
                    const Divider(height: 24, color: AppColors.borderColor),
                    const SupplierPagination(),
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
    return Consumer<SuppliersProvider>(
      builder: (context, provider, child) {
        if (_viewMode == SupplierViewMode.add) {
          return AddSupplierScreen(onBack: _backToList);
        }

        if (_viewMode == SupplierViewMode.edit && _selectedSupplier != null) {
          return AddSupplierScreen(
            supplierToEdit: _selectedSupplier,
            onBack: _backToList,
          );
        }

        if (_viewMode == SupplierViewMode.details && _selectedSupplier != null) {
          return SupplierDetailsScreen(
            supplier: _selectedSupplier!,
            onBack: _backToList,
            onEdit: () => _openEditSupplier(_selectedSupplier!),
          );
        }

        return _buildMainView(context);
      },
    );
  }
}
