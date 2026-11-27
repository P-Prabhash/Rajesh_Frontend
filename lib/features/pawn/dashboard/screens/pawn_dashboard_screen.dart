import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../../layout/pawn_layout.dart';
import '../../navigation/pawn_sidebar.dart';

class PawnDashboardScreen extends StatefulWidget {
  const PawnDashboardScreen({super.key});

  @override
  State<PawnDashboardScreen> createState() => _PawnDashboardScreenState();
}

class _PawnDashboardScreenState extends State<PawnDashboardScreen> {
  int _selectedIndex = 0;

  // Filter Date States
  String _selectedPeriod = 'This Month';
  DateTime? _fromDate = DateTime(2026, 11, 1);
  DateTime? _toDate = DateTime(2026, 11, 27);

  void _showInterestCalculatorDialog() {
    final principalController = TextEditingController();
    final rateController = TextEditingController(text: '1.5');
    final monthsController = TextEditingController(text: '3');
    double calculatedInterest = 0.0;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: AppColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: AppColors.borderColor, width: 1.5),
          ),
          title: Text('Gold Pawn Interest Calculator', style: AppTextStyles.headingSmall),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: principalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Loan Principal Amount (₹)',
                  hintText: 'e.g. 50000',
                ),
                onChanged: (_) {
                  final p = double.tryParse(principalController.text) ?? 0;
                  final r = double.tryParse(rateController.text) ?? 1.5;
                  final m = double.tryParse(monthsController.text) ?? 1;
                  setDialogState(() {
                    calculatedInterest = (p * r * m) / 100;
                  });
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: rateController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Interest Rate (%/mo)'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: monthsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Period (Months)'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F6F9),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total Interest:', style: AppTextStyles.labelStyle),
                    Text(
                      '₹ ${calculatedInterest.toStringAsFixed(2)}',
                      style: AppTextStyles.headingSmall.copyWith(color: AppColors.primaryDark),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('CLOSE'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleContent() {
    if (_selectedIndex == 0) {
      return _buildPawnOverview();
    }

    final item = PawnSidebar.items[_selectedIndex];
    return EmptyStateWidget(
      title: 'Rajesh Pawn: ${item.title}',
      subtitle: 'Integrated Pawn module ready for live database synchronization.',
      icon: Icons.account_balance_outlined,
    );
  }

  Widget _buildPawnOverview() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Dashboard Header Area
          _buildHeaderSection(),
          const SizedBox(height: 24),

          // 2. Primary KPI Cards (Row of 6)
          _buildPrimaryKpiCards(),
          const SizedBox(height: 24),

          // 3. Gold Inventory Summary Cards (Row of 8)
          _buildInventorySummaryCards(),
          const SizedBox(height: 24),

          // 4. Quick Actions
          _buildQuickActionsSection(),
          const SizedBox(height: 24),

          // 5. Loan & Payment Overview Chart + Status & Collateral
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 950;
              return isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 11, child: _buildChartCard()),
                        const SizedBox(width: 20),
                        Expanded(flex: 7, child: _buildLoanStatusAndCollateralSection()),
                      ],
                    )
                  : Column(
                      children: [
                        _buildChartCard(),
                        const SizedBox(height: 20),
                        _buildLoanStatusAndCollateralSection(),
                      ],
                    );
            },
          ),
          const SizedBox(height: 24),

          // 6. Recent Transactions & Today's Summary Row
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 950;
              return isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 11, child: _buildRecentTransactionsCard()),
                        const SizedBox(width: 20),
                        Expanded(flex: 7, child: _buildTodaySummaryCard()),
                      ],
                    )
                  : Column(
                      children: [
                        _buildRecentTransactionsCard(),
                        const SizedBox(height: 20),
                        _buildTodaySummaryCard(),
                      ],
                    );
            },
          ),
        ],
      ),
    );
  }

  // 1. Header Section
  Widget _buildHeaderSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 800;
          return Flex(
            direction: isNarrow ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: isNarrow ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to Rajesh Jewellery',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Manage customers, pawn loans, payments, gold items and business reports.',
                    style: GoogleFonts.poppins(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
              if (isNarrow) const SizedBox(height: 16),

              // Date Filters
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  // Period Dropdown
                  Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F6F9),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedPeriod,
                        style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedPeriod = val);
                        },
                        items: ['Today', 'This Week', 'This Month', 'This Year', 'Custom']
                            .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                            .toList(),
                      ),
                    ),
                  ),

                  // From Date
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _fromDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) setState(() => _fromDate = picked);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F6F9),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_month, size: 14, color: AppColors.primary),
                          const SizedBox(width: 6),
                          Text(
                            _fromDate != null ? DateFormat('dd MMM').format(_fromDate!) : 'From',
                            style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // To Date
                  InkWell(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _toDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2030),
                      );
                      if (picked != null) setState(() => _toDate = picked);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F6F9),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_month, size: 14, color: AppColors.primary),
                          const SizedBox(width: 6),
                          Text(
                            _toDate != null ? DateFormat('dd MMM').format(_toDate!) : 'To',
                            style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                          ),
                        ],
                      ),
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Date filters applied to dashboard analytics.')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    ),
                    child: Text('Apply', style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  // 2. Primary KPI Cards (6 Cards)
  Widget _buildPrimaryKpiCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        int count = 6;
        if (w < 600) count = 1;
        else if (w < 1000) count = 2;
        else if (w < 1300) count = 3;

        return GridView(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            mainAxisExtent: 100,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _buildKpiCard('Total Customers', '8', Icons.people_outline, const Color(0xFF2563EB)),
            _buildKpiCard('Active Loans', '14', Icons.account_balance_wallet_outlined, AppColors.primary),
            _buildKpiCard('Total Given Loan', '₹ 84,50,000.00', Icons.payments_outlined, const Color(0xFFD97706)),
            _buildKpiCard('Total Collection', '₹ 12,45,000.00', Icons.monetization_on_outlined, AppColors.success),
            _buildKpiCard('Gold Collateral', '8,420.00 g', Icons.shield_outlined, const Color(0xFFB8860B)),
            _buildKpiCard('Outstanding Balance', '₹ 72,05,000.00', Icons.pending_actions_outlined, AppColors.danger),
          ],
        );
      },
    );
  }

  Widget _buildKpiCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(label, style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.textSecondary), overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(value, style: GoogleFonts.playfairDisplay(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textPrimary), overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 3. Gold Inventory Summary Cards (Row of 8)
  Widget _buildInventorySummaryCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        int count = 8;
        if (w < 600) count = 2;
        else if (w < 1000) count = 4;

        return GridView(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            mainAxisExtent: 80,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _buildCompactCard('Total Gold Items', '342', AppColors.primary),
            _buildCompactCard('Available Items', '120', AppColors.success),
            _buildCompactCard('Pledged Items', '220', const Color(0xFFD97706)),
            _buildCompactCard('Released Items', '22', AppColors.info),
            _buildCompactCard('Total Gold Wt', '8,420.00 g', AppColors.primary),
            _buildCompactCard('Available Wt', '2,100.00 g', AppColors.success),
            _buildCompactCard('Pledged Wt', '5,820.00 g', const Color(0xFFD97706)),
            _buildCompactCard('Released Wt', '500.00 g', AppColors.info),
          ],
        );
      },
    );
  }

  Widget _buildCompactCard(String label, String val, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.textSecondary), overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(val, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: color), overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  // 4. Quick Actions
  Widget _buildQuickActionsSection() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Quick Actions', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              _buildActionButton('New Customer', Icons.person_add_outlined, () => context.go('/jewellery/customers')),
              _buildActionButton('New Pawn Loan', Icons.add_card_outlined, () => context.go('/pawn/create-loan')),
              _buildActionButton('New Payment', Icons.payments_outlined, () => context.go('/pawn/loan-payment')),
              _buildActionButton('Gold Items', Icons.diamond_outlined, () => context.go('/jewellery/inventory')),
              _buildActionButton('Interest Calculator', Icons.calculate_outlined, _showInterestCalculatorDialog),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, VoidCallback onTap) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16, color: Colors.white),
      label: Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
    );
  }

  // 5. Chart Card
  Widget _buildChartCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Loan & Payment Overview', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          Text('Monthly loan disbursements vs payments received comparison.', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          SizedBox(
            height: 220,
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: ['12L', '10L', '8L', '6L', '4L', '2L', '0']
                      .map((l) => Text(l, style: GoogleFonts.poppins(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary)))
                      .toList(),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomPaint(
                    painter: PawnChartPainter(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(left: 32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov']
                  .map((m) => Text(m, style: GoogleFonts.poppins(fontSize: 10.5, fontWeight: FontWeight.bold, color: AppColors.textSecondary)))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  // 6 & 7. Loan Status & Gold Collateral Status
  Widget _buildLoanStatusAndCollateralSection() {
    return Column(
      children: [
        // Loan Status Summary
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Loan Status Summary', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 12),
              _buildStatusRow('Active Loans', '14', AppColors.primary, Icons.check_circle_outline),
              const Divider(height: 14),
              _buildStatusRow('Closed Loans', '32', AppColors.success, Icons.task_alt),
              const Divider(height: 14),
              _buildStatusRow('Released Loans', '22', AppColors.info, Icons.lock_open),
              const Divider(height: 14),
              _buildStatusRow('Overdue Loans', '3', AppColors.danger, Icons.warning_amber),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Gold Collateral Donut
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Gold Collateral Status', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 12),
              Row(
                children: [
                  SizedBox(
                    width: 90,
                    height: 90,
                    child: CustomPaint(painter: DonutPainter()),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Pledged: 5,820g (69%)', style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: const Color(0xFFD97706))),
                        Text('Available: 2,100g (25%)', style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.success)),
                        Text('Released: 500g (6%)', style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.info)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusRow(String title, String count, Color color, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(child: Text(title, style: GoogleFonts.poppins(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary))),
        Text(count, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  // 8. Recent Transactions Card
  Widget _buildRecentTransactionsCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Transactions', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              TextButton(onPressed: () => context.go('/pawn/loan-payment'), child: const Text('View All')),
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 16,
              columns: [
                DataColumn(label: Text('S.No', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11.5))),
                DataColumn(label: Text('Date & Time', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11.5))),
                DataColumn(label: Text('Customer', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11.5))),
                DataColumn(label: Text('Transaction', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11.5))),
                DataColumn(label: Text('Reference No.', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11.5))),
                DataColumn(label: Text('Amount', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11.5))),
                DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 11.5))),
              ],
              rows: [
                _buildDataRow('1', '25 Nov 12:40', 'Prabhas', 'Loan Interest', 'PAY-PL-8805', '₹ 13,500.00', 'Completed', AppColors.success),
                _buildDataRow('2', '25 Nov 11:20', 'Ramesh K', 'New Pawn Loan', 'PL-2026-8804', '₹ 1,50,000.00', 'Active', AppColors.primary),
                _buildDataRow('3', '24 Nov 16:10', 'Lalitha S', 'Gold Release', 'REL-PL-8801', '₹ 50,000.00', 'Released', AppColors.info),
              ],
            ),
          ),
        ],
      ),
    );
  }

  DataRow _buildDataRow(String sno, String dt, String cust, String tx, String ref, String amt, String st, Color col) {
    return DataRow(
      cells: [
        DataCell(Text(sno, style: GoogleFonts.poppins(fontSize: 11.5))),
        DataCell(Text(dt, style: GoogleFonts.poppins(fontSize: 11.5))),
        DataCell(Text(cust, style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold))),
        DataCell(Text(tx, style: GoogleFonts.poppins(fontSize: 11.5))),
        DataCell(Text(ref, style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.primaryDark))),
        DataCell(Text(amt, style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold))),
        DataCell(Text(st, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: col))),
      ],
    );
  }

  // 9. Today's Summary
  Widget _buildTodaySummaryCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Today's Summary", style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 14),
          _buildSummaryItem('New Loans Issued', '₹ 1,50,000.00', Icons.add_card_outlined),
          const Divider(height: 16),
          _buildSummaryItem('Payments Received', '₹ 45,000.00', Icons.payments_outlined),
          const Divider(height: 16),
          _buildSummaryItem('Releases Processed', '1 Item', Icons.lock_open_outlined),
          const Divider(height: 16),
          _buildSummaryItem('New Customers', '2 Accounts', Icons.person_add_outlined),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(child: Text(label, style: GoogleFonts.poppins(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary))),
        Text(value, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return PawnLayout(
      selectedIndex: _selectedIndex,
      onItemSelected: (index) {
        setState(() => _selectedIndex = index);
      },
      child: _buildModuleContent(),
    );
  }
}

class PawnChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = const Color(0xFFC58A16)
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [const Color(0xFFC58A16).withValues(alpha: 0.3), Colors.white],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.cubicTo(size.width * 0.2, size.height * 0.4, size.width * 0.4, size.height * 0.8, size.width * 0.6, size.height * 0.3);
    path.cubicTo(size.width * 0.8, size.height * 0.2, size.width * 0.9, size.height * 0.5, size.width, size.height * 0.1);

    final fillPath = Path.from(path);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.5;

    final p1 = Paint()..color = const Color(0xFFD97706)..style = PaintingStyle.stroke..strokeWidth = 14;
    final p2 = Paint()..color = AppColors.success..style = PaintingStyle.stroke..strokeWidth = 14;
    final p3 = Paint()..color = AppColors.info..style = PaintingStyle.stroke..strokeWidth = 14;

    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), 0, 4.3, false, p1);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), 4.3, 1.5, false, p2);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), 5.8, 0.48, false, p3);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
