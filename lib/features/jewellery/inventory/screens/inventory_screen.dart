import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/inventory_item_model.dart';
import '../providers/inventory_provider.dart';
import '../widgets/inventory_category_tabs.dart';
import '../widgets/inventory_empty_state.dart';
import '../widgets/inventory_filter_bar.dart';
import '../widgets/inventory_header.dart';
import '../widgets/inventory_search_bar.dart';
import '../widgets/inventory_summary_card.dart';
import '../widgets/inventory_table.dart';
import 'add_inventory_screen.dart';
import 'edit_inventory_screen.dart';
import 'inventory_details_screen.dart';
import 'stock_adjustment_screen.dart';
import 'stock_movement_screen.dart';

enum InventoryViewMode { list, add, details, edit, movement, adjustment }

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  InventoryViewMode _viewMode = InventoryViewMode.list;
  InventoryItemModel? _selectedItem;

  void _openAddItem() {
    setState(() {
      _viewMode = InventoryViewMode.add;
    });
  }

  void _openDetails(InventoryItemModel item) {
    setState(() {
      _selectedItem = item;
      _viewMode = InventoryViewMode.details;
    });
  }

  void _openEdit(InventoryItemModel item) {
    setState(() {
      _selectedItem = item;
      _viewMode = InventoryViewMode.edit;
    });
  }

  void _openMovement() {
    setState(() {
      _viewMode = InventoryViewMode.movement;
    });
  }

  void _openAdjustment([InventoryItemModel? item]) {
    setState(() {
      _selectedItem = item;
      _viewMode = InventoryViewMode.adjustment;
    });
  }

  void _backToList() {
    setState(() {
      _viewMode = InventoryViewMode.list;
      _selectedItem = null;
    });
  }

  Widget _buildContent(BuildContext context) {
    if (_viewMode == InventoryViewMode.add) {
      return AddInventoryScreen(onBack: _backToList);
    }

    if (_viewMode == InventoryViewMode.details && _selectedItem != null) {
      return InventoryDetailsScreen(
        item: _selectedItem!,
        onBack: _backToList,
        onEdit: () => _openEdit(_selectedItem!),
        onAdjust: () => _openAdjustment(_selectedItem!),
      );
    }

    if (_viewMode == InventoryViewMode.edit && _selectedItem != null) {
      return EditInventoryScreen(
        item: _selectedItem!,
        onBack: _backToList,
      );
    }

    if (_viewMode == InventoryViewMode.movement) {
      return StockMovementScreen(onBack: _backToList);
    }

    if (_viewMode == InventoryViewMode.adjustment) {
      return StockAdjustmentScreen(
        item: _selectedItem,
        onBack: _backToList,
      );
    }

    return Consumer<InventoryProvider>(
      builder: (context, provider, child) {
        final itemsList = provider.filteredItems;

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Inventory Header (Add Item & Stock Movement buttons)
              InventoryHeader(
                onAddItemPressed: _openAddItem,
                onStockMovementPressed: _openMovement,
              ),
              const SizedBox(height: 20),

              // 2. Summary KPI Cards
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
                      InventorySummaryCard(
                        title: 'Total Items',
                        value: '${provider.totalItemsCount} Units',
                        icon: Icons.diamond_outlined,
                        subtitle: 'Available stock quantity',
                      ),
                      InventorySummaryCard(
                        title: 'Gold Stock',
                        value: '${provider.goldStockGrams.toStringAsFixed(2)} g',
                        icon: Icons.inventory_2_outlined,
                        subtitle: 'Total gold stock weight',
                      ),
                      InventorySummaryCard(
                        title: 'Silver Stock',
                        value: '${provider.silverStockGrams.toStringAsFixed(2)} g',
                        icon: Icons.savings_outlined,
                        subtitle: 'Total silver stock weight',
                      ),
                      InventorySummaryCard(
                        title: 'Stock Valuation',
                        value: '₹ ${provider.totalStockValuation.toStringAsFixed(2)}',
                        icon: Icons.account_balance_outlined,
                        subtitle: 'Total inventory asset value',
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),

              // 3. Category Segmented Tabs
              InventoryCategoryTabs(
                selectedTab: provider.selectedTab,
                onTabSelected: (tabIdx) => provider.setSelectedTab(tabIdx),
              ),
              const SizedBox(height: 16),

              // 4. Search & Filters Toolbar Card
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
                    InventorySearchBar(
                      value: provider.searchQuery,
                      onChanged: (val) => provider.setSearchQuery(val),
                    ),
                    const SizedBox(height: 14),
                    const InventoryFilterBar(),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 5. Inventory Table or Empty State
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
                child: itemsList.isEmpty
                    ? InventoryEmptyState(
                        onAddItemPressed: _openAddItem,
                      )
                    : InventoryTable(
                        items: itemsList,
                        onView: (item) => _openDetails(item),
                        onEdit: (item) => _openEdit(item),
                        onAdjust: (item) => _openAdjustment(item),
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
      create: (_) => InventoryProvider(),
      child: _buildContent(context),
    );
  }
}
