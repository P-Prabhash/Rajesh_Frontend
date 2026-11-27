import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/constants/asset_constants.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../../navigation/jewellery_sidebar.dart';
import '../providers/jewellery_dashboard_provider.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/dashboard_stat_card.dart';
import '../widgets/quick_actions_card.dart';
import '../widgets/recent_transactions.dart';
import '../widgets/sales_overview_card.dart';

class JewelleryDashboardScreen extends StatefulWidget {
  const JewelleryDashboardScreen({super.key});

  @override
  State<JewelleryDashboardScreen> createState() =>
      _JewelleryDashboardScreenState();
}

class _JewelleryDashboardScreenState extends State<JewelleryDashboardScreen> {
  final int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<JewelleryDashboardProvider>(context, listen: false).fetchDashboardData();
      }
    });
  }

  Widget _buildModuleContent() {
    if (_selectedIndex == 0) {
      return _buildOverviewDashboard();
    }

    final currentItem = JewellerySidebar.allItems[_selectedIndex];
    return EmptyStateWidget(
      title: 'Rajesh Jewellery: ${currentItem.title}',
      subtitle: 'Module ready for live backend API synchronization.',
      icon: Icons.storefront_outlined,
    );
  }

  Widget _buildOverviewDashboard() {
    return Consumer<JewelleryDashboardProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Dashboard Header
              const DashboardHeader(),
              const SizedBox(height: 24),

              // 2. Summary KPI Cards Row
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
                      DashboardStatCard(
                        label: "Total Revenue / Sales",
                        value: '₹ ${provider.todaySales.toStringAsFixed(2)}',
                        description: 'Live sales revenue data',
                        iconSvgPath: AssetConstants.salesIcon,
                        fallbackIcon: Icons.currency_rupee,
                      ),
                      DashboardStatCard(
                        label: 'Total Customers',
                        value: '${provider.totalCustomers}',
                        description: 'Registered active customers',
                        iconSvgPath: AssetConstants.customersIcon,
                        fallbackIcon: Icons.people_outline,
                      ),
                      DashboardStatCard(
                        label: 'Inventory Items',
                        value: '${provider.inventoryItems} Stock',
                        description: 'Available gold & silver stock',
                        iconSvgPath: AssetConstants.inventoryIcon,
                        fallbackIcon: Icons.diamond_outlined,
                      ),
                      DashboardStatCard(
                        label: 'Purchase Expenditure',
                        value: '₹ ${provider.purchaseAmount.toStringAsFixed(2)}',
                        description: 'Total purchase expenditure',
                        iconSvgPath: AssetConstants.purchaseIcon,
                        fallbackIcon: Icons.shopping_bag_outlined,
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 24),

              // 3. Sales Overview & Quick Actions Row
              LayoutBuilder(
                builder: (context, constraints) {
                  final isDesktop = constraints.maxWidth >= 950;
                  return isDesktop
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Expanded(
                              flex: 11,
                              child: SalesOverviewCard(),
                            ),
                            SizedBox(width: 20),
                            Expanded(
                              flex: 8,
                              child: QuickActionsCard(),
                            ),
                          ],
                        )
                      : Column(
                          children: const [
                            SalesOverviewCard(),
                            SizedBox(height: 20),
                            QuickActionsCard(),
                          ],
                        );
                },
              ),

              const SizedBox(height: 28),

              // 4. Recent Transactions Section
              const RecentTransactions(),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildModuleContent();
  }
}
