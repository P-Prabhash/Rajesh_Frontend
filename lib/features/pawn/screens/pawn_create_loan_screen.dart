import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/gold_gradient_button.dart';

class PawnCreateLoanScreen extends StatefulWidget {
  const PawnCreateLoanScreen({super.key});

  @override
  State<PawnCreateLoanScreen> createState() => _PawnCreateLoanScreenState();
}

class _PawnCreateLoanScreenState extends State<PawnCreateLoanScreen> {
  final _customerCtrl = TextEditingController(text: 'Prabhas (+919876543299)');
  final _loanNoCtrl = TextEditingController(text: 'PL-2026-8805');
  final _historicalNoCtrl = TextEditingController(text: 'OLD-PL-104');

  final _itemNameCtrl = TextEditingController(text: '22K Gold Antique Necklace Pledged');
  final _grossWtCtrl = TextEditingController(text: '28.5');
  final _netWtCtrl = TextEditingController(text: '28.0');

  final _loanAmountCtrl = TextEditingController(text: '150000.0');
  final _interestRateCtrl = TextEditingController(text: '1.5');
  final _monthsCtrl = TextEditingController(text: '6');

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Create Gold Pawn Loan', style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Issue new gold pawn loan, register pledged ornaments, and compute interest.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              GoldGradientButton(
                text: 'Save Pawn Loan',
                width: 170,
                height: 42,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Pawn Loan ${_loanNoCtrl.text} saved to database!'), backgroundColor: AppColors.success),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Form Box
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Customer & Loan Number', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryMaroon)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: TextField(controller: _customerCtrl, decoration: const InputDecoration(labelText: 'Pawn Customer *'))),
                    const SizedBox(width: 16),
                    Expanded(child: TextField(controller: _loanNoCtrl, decoration: const InputDecoration(labelText: 'New Loan Number'))),
                    const SizedBox(width: 16),
                    Expanded(child: TextField(controller: _historicalNoCtrl, decoration: const InputDecoration(labelText: 'Manual Historical Loan Number'))),
                  ],
                ),
                const SizedBox(height: 20),

                Text('Pledged Gold Item Details', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryMaroon)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: TextField(controller: _itemNameCtrl, decoration: const InputDecoration(labelText: 'Pledged Gold Item Name *'))),
                    const SizedBox(width: 16),
                    Expanded(child: TextField(controller: _grossWtCtrl, decoration: const InputDecoration(labelText: 'Gross Weight (g)'))),
                    const SizedBox(width: 16),
                    Expanded(child: TextField(controller: _netWtCtrl, decoration: const InputDecoration(labelText: 'Net Weight (g) *'))),
                  ],
                ),
                const SizedBox(height: 20),

                Text('Financial Loan Calculation', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryMaroon)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: TextField(controller: _loanAmountCtrl, decoration: const InputDecoration(labelText: 'Sanctioned Loan Principal (₹) *'))),
                    const SizedBox(width: 16),
                    Expanded(child: TextField(controller: _interestRateCtrl, decoration: const InputDecoration(labelText: 'Monthly Interest Rate (%/mo)'))),
                    const SizedBox(width: 16),
                    Expanded(child: TextField(controller: _monthsCtrl, decoration: const InputDecoration(labelText: 'Tenure (Months)'))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
