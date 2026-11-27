import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';
import '../../dashboard/providers/jewellery_dashboard_provider.dart';
import '../models/inventory_item_model.dart';
import '../providers/inventory_provider.dart';

class StockAdjustmentScreen extends StatefulWidget {
  final InventoryItemModel? item;
  final VoidCallback onBack;

  const StockAdjustmentScreen({
    super.key,
    this.item,
    required this.onBack,
  });

  @override
  State<StockAdjustmentScreen> createState() => _StockAdjustmentScreenState();
}

class _StockAdjustmentScreenState extends State<StockAdjustmentScreen> {
  final _qtyController = TextEditingController(text: '1');
  final _reasonController = TextEditingController();
  String _adjustmentType = 'Increase Stock';

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<InventoryProvider>(context, listen: false);
    final targetItem = widget.item ?? (provider.items.isNotEmpty ? provider.items.first : null);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                onPressed: widget.onBack,
              ),
              const SizedBox(width: 8),
              Text('Stock Adjustment', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            ],
          ),
          const SizedBox(height: 20),

          if (targetItem != null)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Target Item: ${targetItem.itemName} (${targetItem.itemCode})', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Current Available Stock: ${targetItem.availableQuantity} Items (${(targetItem.netWeight * targetItem.availableQuantity).toStringAsFixed(2)} g)', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Adjustment Type', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                            const SizedBox(height: 4),
                            Container(
                              height: 42,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(color: AppColors.sidebarBackground, borderRadius: BorderRadius.circular(10), border: Border.all(color: AppColors.borderColor)),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: _adjustmentType,
                                  isExpanded: true,
                                  icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
                                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                  onChanged: (val) {
                                    if (val != null) setState(() => _adjustmentType = val);
                                  },
                                  items: ['Increase Stock', 'Decrease Stock', 'Correct Stock']
                                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                                      .toList(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Adjustment Quantity', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                            const SizedBox(height: 4),
                            TextFormField(
                              controller: _qtyController,
                              keyboardType: TextInputType.number,
                              style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
                              decoration: InputDecoration(
                                hintText: 'Enter quantity',
                                filled: true,
                                fillColor: AppColors.sidebarBackground,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.borderColor)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.8)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Text('Adjustment Reason / Audit Notes *', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 4),
                  TextFormField(
                    controller: _reasonController,
                    maxLines: 3,
                    style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Provide a reason for stock adjustment (e.g. Audit correction, physical stock verify)',
                      filled: true,
                      fillColor: AppColors.sidebarBackground,
                      contentPadding: const EdgeInsets.all(12),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.borderColor)),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.8)),
                    ),
                  ),
                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: widget.onBack,
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 14),
                      GoldGradientButton(
                        text: 'Submit Adjustment',
                        width: 180,
                        height: 44,
                        onPressed: () async {
                          final qty = int.tryParse(_qtyController.text) ?? 1;
                          final change = _adjustmentType == 'Decrease Stock' ? -qty : qty;
                          final reason = _reasonController.text.trim().isNotEmpty ? _reasonController.text.trim() : 'Manual Adjustment';

                          final dashboardProvider = Provider.of<JewelleryDashboardProvider>(context, listen: false);
                          await provider.adjustStock(targetItem.itemCode, change, reason, onLiveUpdate: () {
                            dashboardProvider.fetchDashboardData();
                          });
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Stock adjustment submitted for ${targetItem.itemCode}')),
                            );
                            widget.onBack();
                          }
                        },
                      ),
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
