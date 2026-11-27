import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/inventory_item_model.dart';
import '../widgets/inventory_status_badge.dart';

class InventoryDetailsScreen extends StatelessWidget {
  final InventoryItemModel item;
  final VoidCallback onBack;
  final VoidCallback onEdit;
  final VoidCallback onAdjust;

  const InventoryDetailsScreen({
    super.key,
    required this.item,
    required this.onBack,
    required this.onEdit,
    required this.onAdjust,
  });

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
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                    onPressed: onBack,
                    tooltip: 'Back to Inventory List',
                  ),
                  const SizedBox(width: 8),
                  Text('Item Code: ${item.itemCode}', style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                ],
              ),
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: onAdjust,
                    style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.borderColor)),
                    icon: const Icon(Icons.tune, size: 16, color: AppColors.primary),
                    label: Text('Adjust Stock', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryDark, fontSize: 13)),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: onEdit,
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                    icon: const Icon(Icons.edit, size: 16, color: Colors.white),
                    label: Text('Edit Item', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Details Card Container
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 800),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.itemName, style: GoogleFonts.playfairDisplay(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                          Text('Category: ${item.category} | Metal: ${item.metalType} | Purity: ${item.purity}', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
                        ],
                      ),
                      InventoryStatusBadge(status: item.stockStatus),
                    ],
                  ),
                  const Divider(height: 32, color: AppColors.borderColor),

                  // Weight Details
                  Text('Weight Specifications', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildInfoTile('Gross Weight', '${item.grossWeight.toStringAsFixed(2)} g'),
                      _buildInfoTile('Stone Weight', '${item.stoneWeight.toStringAsFixed(2)} g'),
                      _buildInfoTile('Net Weight', '${item.netWeight.toStringAsFixed(2)} g'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Stock & Storage
                  Text('Stock & Storage Details', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildInfoTile('Available Quantity', '${item.availableQuantity} Items'),
                      _buildInfoTile('Min Stock Alert', '${item.minStockLevel} Items'),
                      _buildInfoTile('Storage Location', item.stockLocation),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Valuation
                  Text('Pricing & Valuation Details', style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildInfoTile('Metal Rate', '₹ ${item.metalRate}/g'),
                      _buildInfoTile('Making Charges', '₹ ${item.makingCharges}'),
                      _buildInfoTile('Item Valuation', '₹ ${item.valuation.toStringAsFixed(2)}', isHighlight: true),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(String label, String value, {bool isHighlight = false}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: AppColors.sidebarBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textMuted, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(value, style: GoogleFonts.poppins(fontSize: 13.5, fontWeight: FontWeight.bold, color: isHighlight ? AppColors.primaryDark : AppColors.textPrimary)),
          ],
        ),
      ),
    );
  }
}
