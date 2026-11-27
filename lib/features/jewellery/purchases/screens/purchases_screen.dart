import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/purchase_model.dart';
import '../providers/purchases_provider.dart';
import '../widgets/purchase_empty_state.dart';
import '../widgets/purchase_filter_bar.dart';
import '../widgets/purchase_header.dart';
import '../widgets/purchase_search_bar.dart';
import '../widgets/purchase_summary_card.dart';
import '../widgets/purchase_table.dart';
import 'create_purchase_screen.dart';
import 'edit_purchase_screen.dart';
import 'purchase_details_screen.dart';

enum PurchaseViewMode { list, create, details, edit }

class PurchasesScreen extends StatefulWidget {
  const PurchasesScreen({super.key});

  @override
  State<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends State<PurchasesScreen> {
  PurchaseViewMode _viewMode = PurchaseViewMode.list;
  PurchaseModel? _selectedPurchase;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<PurchasesProvider>(context, listen: false).fetchPurchases();
      }
    });
  }

  void _openCreatePurchase() {
    setState(() {
      _viewMode = PurchaseViewMode.create;
    });
  }

  void _openPurchaseDetails(PurchaseModel purchase) {
    setState(() {
      _selectedPurchase = purchase;
      _viewMode = PurchaseViewMode.details;
    });
  }

  void _backToList() {
    setState(() {
      _viewMode = PurchaseViewMode.list;
      _selectedPurchase = null;
    });
  }

  Widget _buildContent(BuildContext context) {
    if (_viewMode == PurchaseViewMode.create) {
      return CreatePurchaseScreen(onBack: _backToList);
    }

    if (_viewMode == PurchaseViewMode.details && _selectedPurchase != null) {
      return PurchaseDetailsScreen(
        purchase: _selectedPurchase!,
        onBack: _backToList,
      );
    }

    if (_viewMode == PurchaseViewMode.edit && _selectedPurchase != null) {
      return EditPurchaseScreen(
        purchase: _selectedPurchase!,
        onBack: _backToList,
      );
    }

    return Consumer<PurchasesProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(60.0),
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        final purchasesList = provider.filteredPurchases;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Purchase Header with + New Purchase button
              PurchaseHeader(
                onNewPurchasePressed: _openCreatePurchase,
              ),
              const SizedBox(height: 24),

              // 2. Summary Cards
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
                      PurchaseSummaryCard(
                        title: 'Total Purchases',
                        value: '₹ ${provider.totalPurchasesAmount.toStringAsFixed(2)}',
                        icon: Icons.shopping_bag_outlined,
                        subtitle: 'Total recorded purchases',
                      ),
                      PurchaseSummaryCard(
                        title: "Today's Purchases",
                        value: '₹ ${provider.todayPurchasesAmount.toStringAsFixed(2)}',
                        icon: Icons.calendar_today_outlined,
                        subtitle: 'Purchases recorded today',
                      ),
                      PurchaseSummaryCard(
                        title: 'Purchase Transactions',
                        value: '${provider.totalTransactionsCount}',
                        icon: Icons.receipt_long_outlined,
                        subtitle: 'Supplier invoices recorded',
                      ),
                      PurchaseSummaryCard(
                        title: 'Pending Payments',
                        value: '₹ ${provider.pendingPaymentsAmount.toStringAsFixed(2)}',
                        icon: Icons.account_balance_wallet_outlined,
                        subtitle: 'Outstanding supplier balance',
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),

              // 3. Search & Filters Toolbar Card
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
                    PurchaseSearchBar(
                      value: provider.searchQuery,
                      onChanged: (val) => provider.setSearchQuery(val),
                    ),
                    const SizedBox(height: 14),
                    const PurchaseFilterBar(),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 4. Purchase Transactions Table or Empty State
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
                child: purchasesList.isEmpty
                    ? PurchaseEmptyState(
                        onNewPurchasePressed: _openCreatePurchase,
                      )
                    : PurchaseTable(
                        purchases: purchasesList,
                        onView: (p) => _openPurchaseDetails(p),
                        onPrint: (p) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Printing Purchase Receipt ${p.purchaseNumber}...'),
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
