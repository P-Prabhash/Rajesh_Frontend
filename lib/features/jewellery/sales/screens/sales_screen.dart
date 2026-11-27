import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/sale_model.dart';
import '../providers/sales_provider.dart';
import '../widgets/sales_empty_state.dart';
import '../widgets/sales_filter_bar.dart';
import '../widgets/sales_header.dart';
import '../widgets/sales_search_bar.dart';
import '../widgets/sales_summary_card.dart';
import '../widgets/sales_table.dart';
import 'create_sale_screen.dart';
import 'sales_details_screen.dart';

enum SalesViewMode { list, create, details }

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  SalesViewMode _viewMode = SalesViewMode.list;
  SaleModel? _selectedSale;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<SalesProvider>(context, listen: false).fetchSales();
      }
    });
  }

  void _openCreateSale() {
    setState(() {
      _viewMode = SalesViewMode.create;
    });
  }

  void _openSaleDetails(SaleModel sale) {
    setState(() {
      _selectedSale = sale;
      _viewMode = SalesViewMode.details;
    });
  }

  void _backToList() {
    setState(() {
      _viewMode = SalesViewMode.list;
      _selectedSale = null;
    });
  }

  Widget _buildContent(BuildContext context) {
    if (_viewMode == SalesViewMode.create) {
      return CreateSaleScreen(onBack: _backToList);
    }

    if (_viewMode == SalesViewMode.details && _selectedSale != null) {
      return SalesDetailsScreen(
        sale: _selectedSale!,
        onBack: _backToList,
      );
    }

    return Consumer<SalesProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(60.0),
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        final salesList = provider.filteredSales;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Sales Header with + New Sale button
              SalesHeader(
                onNewSalePressed: _openCreateSale,
              ),
              const SizedBox(height: 24),

              // 2. Sales Summary Cards
              LayoutBuilder(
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
                      SalesSummaryCard(
                        title: 'Total Sales',
                        value: '₹ ${provider.totalSalesAmount.toStringAsFixed(2)}',
                        icon: Icons.currency_rupee,
                        subtitle: 'Total recorded sales',
                      ),
                      SalesSummaryCard(
                        title: "Today's Sales",
                        value: '₹ ${provider.todaySalesAmount.toStringAsFixed(2)}',
                        icon: Icons.point_of_sale,
                        subtitle: 'Sales recorded today',
                      ),
                      SalesSummaryCard(
                        title: 'Total Transactions',
                        value: '${provider.totalTransactionsCount}',
                        icon: Icons.receipt_long,
                        subtitle: 'Sales invoices generated',
                      ),
                      SalesSummaryCard(
                        title: 'Pending Payments',
                        value: '₹ ${provider.pendingPaymentsAmount.toStringAsFixed(2)}',
                        icon: Icons.account_balance_wallet,
                        subtitle: 'Outstanding payment balance',
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),

              // 3. Search Bar & Filter Toolbar Card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderColor, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.secondary.withValues(alpha: 0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    SalesSearchBar(
                      value: provider.searchQuery,
                      onChanged: (val) => provider.setSearchQuery(val),
                    ),
                    const SizedBox(height: 14),
                    const SalesFilterBar(),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 4. Sales Table Card or Empty State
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
                child: salesList.isEmpty
                    ? SalesEmptyState(
                        onNewSalePressed: _openCreateSale,
                      )
                    : SalesTable(
                        sales: salesList,
                        onView: (sale) => _openSaleDetails(sale),
                        onPrint: (sale) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Printing Sales Invoice ${sale.invoiceNumber}...'),
                            ),
                          );
                        },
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
    return _buildContent(context);
  }
}
