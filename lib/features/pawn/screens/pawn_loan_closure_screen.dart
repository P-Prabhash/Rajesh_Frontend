import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/gold_gradient_button.dart';

class PawnLoanClosureScreen extends StatefulWidget {
  const PawnLoanClosureScreen({super.key});

  @override
  State<PawnLoanClosureScreen> createState() => _PawnLoanClosureScreenState();
}

class _PawnLoanClosureScreenState extends State<PawnLoanClosureScreen> {
  final _searchCtrl = TextEditingController(text: 'PL-2026-8805');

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
                  Text('Pawn Loan Closure & Gold Release', style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Verify principal settlement, clear interest dues, and release pledged gold ornaments to customer.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              GoldGradientButton(
                text: 'Close Loan & Release Gold',
                width: 230,
                height: 42,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pawn Loan closed and gold released!'), backgroundColor: AppColors.success),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: TextField(controller: _searchCtrl, decoration: const InputDecoration(labelText: 'Pawn Loan Number to Close')),
          ),
        ],
      ),
    );
  }
}
