import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';
import '../models/purchase_item_model.dart';

class PurchaseItemForm extends StatefulWidget {
  final List<PurchaseItemModel> items;
  final ValueChanged<PurchaseItemModel> onAddItem;
  final ValueChanged<int> onRemoveItem;

  const PurchaseItemForm({
    super.key,
    required this.items,
    required this.onAddItem,
    required this.onRemoveItem,
  });

  @override
  State<PurchaseItemForm> createState() => _PurchaseItemFormState();
}

class _PurchaseItemFormState extends State<PurchaseItemForm> {
  final _itemNameController = TextEditingController();
  final _grossWtController = TextEditingController();
  final _netWtController = TextEditingController();
  final _rateController = TextEditingController();
  final _makingController = TextEditingController();

  String _metalType = 'Gold';
  String _purity = '22K';

  double get _calculatedTotal {
    final net = double.tryParse(_netWtController.text) ?? 0.0;
    final rate = double.tryParse(_rateController.text) ?? 0.0;
    final making = double.tryParse(_makingController.text) ?? 0.0;
    return (net * rate) + making;
  }

  void _submitNewItem() {
    final name = _itemNameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter an Item Name')),
      );
      return;
    }

    final gross = double.tryParse(_grossWtController.text) ?? 0.0;
    final net = double.tryParse(_netWtController.text) ?? gross;
    final rate = double.tryParse(_rateController.text) ?? 0.0;
    final making = double.tryParse(_makingController.text) ?? 0.0;

    final item = PurchaseItemModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      metalType: _metalType,
      itemName: name,
      purity: _purity,
      grossWeight: gross,
      netWeight: net,
      ratePerGram: rate,
      makingCharges: making,
      itemTotal: (net * rate) + making,
    );

    widget.onAddItem(item);

    _itemNameController.clear();
    _grossWtController.clear();
    _netWtController.clear();
    _rateController.clear();
    _makingController.clear();
    setState(() {});
  }

  @override
  void dispose() {
    _itemNameController.dispose();
    _grossWtController.dispose();
    _netWtController.dispose();
    _rateController.dispose();
    _makingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add Purchase Items',
          style: GoogleFonts.playfairDisplay(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 14),

        // Input Fields Grid
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.sidebarBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: _buildTextField(
                      controller: _itemNameController,
                      label: 'Item Name *',
                      hint: 'e.g. 22K Gold Antique Ring',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 1,
                    child: _buildDropdown(
                      label: 'Metal',
                      value: _metalType,
                      items: ['Gold', 'Silver'],
                      onChanged: (val) => setState(() => _metalType = val),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 1,
                    child: _buildDropdown(
                      label: 'Purity',
                      value: _purity,
                      items: ['24K', '22K', '18K', '14K', '92.5 Silver'],
                      onChanged: (val) => setState(() => _purity = val),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      controller: _grossWtController,
                      label: 'Gross Wt (g) *',
                      hint: 'e.g. 10.50',
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _netWtController,
                      label: 'Net Wt (g) *',
                      hint: 'e.g. 10.00',
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _rateController,
                      label: 'Rate/g (₹) *',
                      hint: 'e.g. 7150',
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTextField(
                      controller: _makingController,
                      label: 'Making (₹)',
                      hint: 'e.g. 1500',
                      keyboardType: TextInputType.number,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Item Total: ₹ ${_calculatedTotal.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  GoldGradientButton(
                    text: '+ Add Item To List',
                    width: 170,
                    height: 38,
                    onPressed: _submitNewItem,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Added Items List Table
        if (widget.items.isNotEmpty) ...[
          Text(
            'Added Items (${widget.items.length})',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, idx) {
              final item = widget.items[idx];
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.borderColor),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.itemName,
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            'Metal: ${item.metalType} | Purity: ${item.purity} | Net Wt: ${item.netWeight}g | Rate: ₹${item.ratePerGram}/g | Making: ₹${item.makingCharges}',
                            style: GoogleFonts.poppins(
                              fontSize: 11.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        '₹ ${item.itemTotal.toStringAsFixed(2)}',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                        textAlign: TextAlign.end,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.danger, size: 20),
                      onPressed: () => widget.onRemoveItem(idx),
                      tooltip: 'Remove Item',
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 11.5,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          onChanged: onChanged,
          style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(fontSize: 11.5, color: AppColors.textMuted),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 11.5,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary, size: 18),
              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              onChanged: (val) {
                if (val != null) onChanged(val);
              },
              items: items
                  .map((i) => DropdownMenuItem(value: i, child: Text(i)))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
