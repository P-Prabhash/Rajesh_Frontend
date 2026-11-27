import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';
import '../models/inventory_item_model.dart';

class InventoryItemForm extends StatefulWidget {
  final Function(InventoryItemModel item, bool addAnother) onSubmit;
  final VoidCallback onCancel;

  const InventoryItemForm({
    super.key,
    required this.onSubmit,
    required this.onCancel,
  });

  @override
  State<InventoryItemForm> createState() => _InventoryItemFormState();
}

class _InventoryItemFormState extends State<InventoryItemForm> {
  final _formKey = GlobalKey<FormState>();

  final _itemNameController = TextEditingController();
  final _barcodeController = TextEditingController();
  final _descriptionController = TextEditingController();

  final _grossWtController = TextEditingController(text: '15.0');
  final _stoneWtController = TextEditingController(text: '0.0');
  final _netWtController = TextEditingController(text: '15.0');

  final _metalRateController = TextEditingController(text: '6850.0');
  final _makingController = TextEditingController(text: '1500.0');
  final _wastageController = TextEditingController(text: '0.0');
  final _purchaseCostController = TextEditingController(text: '104250.0');
  final _sellingPriceController = TextEditingController(text: '110000.0');

  final _openingQtyController = TextEditingController(text: '5');
  final _availableQtyController = TextEditingController(text: '5');
  final _minStockController = TextEditingController(text: '2');
  final _locationController = TextEditingController(text: 'Main Vault Tray A-1');

  String _metalType = 'Gold';
  String _category = 'Rings';
  String _purity = '22K';

  void _submit(bool addAnother) {
    if (_formKey.currentState!.validate()) {
      final code = 'RJ-${_metalType == "Gold" ? "GLD" : "SLV"}-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';
      final gross = double.tryParse(_grossWtController.text) ?? 0.0;
      final stone = double.tryParse(_stoneWtController.text) ?? 0.0;
      final net = (gross - stone) < 0 ? gross : (gross - stone);
      final rate = double.tryParse(_metalRateController.text) ?? 0.0;
      final making = double.tryParse(_makingController.text) ?? 0.0;
      final availQty = int.tryParse(_availableQtyController.text) ?? 1;
      final minStock = int.tryParse(_minStockController.text) ?? 2;

      final cost = (net * rate) + making;
      final status = availQty == 0 ? 'Out of Stock' : (availQty <= minStock ? 'Low Stock' : 'In Stock');

      final item = InventoryItemModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        itemCode: code,
        barcode: _barcodeController.text.trim(),
        itemName: _itemNameController.text.trim(),
        metalType: _metalType,
        category: _category,
        description: _descriptionController.text.trim(),
        purity: _purity,
        grossWeight: gross,
        stoneWeight: stone,
        netWeight: net,
        openingQuantity: int.tryParse(_openingQtyController.text) ?? 1,
        availableQuantity: availQty,
        minStockLevel: minStock,
        metalRate: rate,
        makingCharges: making,
        purchaseCost: cost,
        sellingPrice: double.tryParse(_sellingPriceController.text) ?? cost,
        valuation: cost,
        stockStatus: status,
        stockLocation: _locationController.text.trim(),
      );

      widget.onSubmit(item, addAnother);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section A: Item Information
          _buildSectionHeader('Item Information'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _itemNameController,
                  label: 'Item Name *',
                  hint: 'Enter item title (e.g. 22K Gold Ring)',
                  validator: (v) => v == null || v.trim().isEmpty ? 'Item name is required' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _barcodeController,
                  label: 'Barcode / QR Code',
                  hint: 'Enter or scan barcode',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildDropdownField(
                  label: 'Metal Type',
                  value: _metalType,
                  items: ['Gold', 'Silver'],
                  onChanged: (val) => setState(() => _metalType = val),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDropdownField(
                  label: 'Jewellery Category',
                  value: _category,
                  items: ['Rings', 'Chains', 'Necklaces', 'Bangles', 'Bracelets', 'Earrings', 'Pendants', 'Coins', 'Other'],
                  onChanged: (val) => setState(() => _category = val),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDropdownField(
                  label: 'Purity',
                  value: _purity,
                  items: ['24K', '22K', '18K', '14K', '92.5 Silver'],
                  onChanged: (val) => setState(() => _purity = val),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Section B: Weight Details
          _buildSectionHeader('Weight & Purity Details'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _grossWtController,
                  label: 'Gross Weight (g) *',
                  hint: 'Gross weight',
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _stoneWtController,
                  label: 'Stone Weight (g)',
                  hint: 'Stone weight',
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _netWtController,
                  label: 'Net Weight (g) *',
                  hint: 'Net weight',
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Section C: Pricing & Valuation
          _buildSectionHeader('Pricing & Rate Details'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _metalRateController,
                  label: 'Metal Rate (₹/g) *',
                  hint: 'Current metal rate',
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _makingController,
                  label: 'Making Charges (₹)',
                  hint: 'Labour charges',
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _sellingPriceController,
                  label: 'Selling Price (₹)',
                  hint: 'Target selling price',
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Section D: Stock Details
          _buildSectionHeader('Stock & Location'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _availableQtyController,
                  label: 'Available Quantity *',
                  hint: 'Opening quantity',
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _minStockController,
                  label: 'Minimum Alert Level',
                  hint: 'Min stock alert threshold',
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _locationController,
                  label: 'Storage Location',
                  hint: 'Tray or Vault location',
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: widget.onCancel,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  side: const BorderSide(color: AppColors.borderColor),
                ),
                child: Text('Cancel', style: GoogleFonts.poppins(color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 14),
              GoldGradientButton(
                text: 'Save Item',
                width: 140,
                height: 44,
                onPressed: () => _submit(false),
              ),
              const SizedBox(width: 14),
              GoldGradientButton(
                text: 'Save & Add Another',
                width: 180,
                height: 44,
                onPressed: () => _submit(true),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(title, style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary));
  }

  Widget _buildDropdownField({required String label, required String value, required List<String> items, required ValueChanged<String> onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        Container(
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.sidebarBackground,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
              style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              onChanged: (val) {
                if (val != null) onChanged(val);
              },
              items: items.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({TextEditingController? controller, required String label, required String hint, TextInputType keyboardType = TextInputType.text, String? Function(String?)? validator}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.textMuted),
            filled: true,
            fillColor: AppColors.sidebarBackground,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.borderColor)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.8)),
          ),
        ),
      ],
    );
  }
}
