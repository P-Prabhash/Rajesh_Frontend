import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';
import '../models/sale_model.dart';

class SalesForm extends StatefulWidget {
  final Function(SaleModel sale, bool printInvoice) onSubmit;
  final VoidCallback onCancel;

  const SalesForm({
    super.key,
    required this.onSubmit,
    required this.onCancel,
  });

  @override
  State<SalesForm> createState() => _SalesFormState();
}

class _SalesFormState extends State<SalesForm> {
  final _formKey = GlobalKey<FormState>();

  // Customer Controllers
  final _customerNameController = TextEditingController();
  final _customerMobileController = TextEditingController();
  final _customerAddressController = TextEditingController();
  final _customerGstController = TextEditingController();

  // Invoice Config
  String _salesType = 'Gold Sale';
  String _paymentMode = 'Cash';
  final double _discount = 0.0;
  double _paidAmount = 0.0;

  // Item List
  final List<SaleItemModel> _items = [];

  // Item Input Controllers
  final _itemNameController = TextEditingController();
  final _grossWtController = TextEditingController();
  final _netWtController = TextEditingController();
  final _rateController = TextEditingController();
  final _makingController = TextEditingController();
  String _itemPurity = '22K';
  String _itemCategory = 'Gold';

  double get _calculatedItemTotal {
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

    final itemAmt = (net * rate) + making;

    setState(() {
      _items.add(
        SaleItemModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          category: _itemCategory,
          name: name,
          purity: _itemPurity,
          grossWeight: gross,
          netWeight: net,
          ratePerGram: rate,
          makingCharges: making,
          amount: itemAmt,
        ),
      );
    });

    _itemNameController.clear();
    _grossWtController.clear();
    _netWtController.clear();
    _rateController.clear();
    _makingController.clear();
  }

  void _removeItem(int index) {
    if (_items.isNotEmpty) {
      setState(() {
        _items.removeAt(index);
      });
    }
  }

  double get subtotal => _items.fold(0.0, (sum, i) => sum + (i.netWeight * i.ratePerGram));
  double get totalMaking => _items.fold(0.0, (sum, i) => sum + i.makingCharges);
  double get totalGrossWeight => _items.fold(0.0, (sum, i) => sum + i.grossWeight);
  double get totalNetWeight => _items.fold(0.0, (sum, i) => sum + i.netWeight);
  double get grandTotal => (subtotal + totalMaking) - _discount;
  double get balance => (grandTotal - _paidAmount) < 0 ? 0.0 : (grandTotal - _paidAmount);

  String get calculatedStatus {
    if (_paidAmount >= grandTotal && grandTotal > 0) return 'Paid';
    if (_paidAmount > 0) return 'Partial';
    return 'Pending';
  }

  void _submitForm(bool printInvoice) {
    if (_formKey.currentState!.validate()) {
      if (_items.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please add at least one item before generating invoice.'),
            backgroundColor: AppColors.danger,
          ),
        );
        return;
      }

      final generatedInvoiceNo = 'RJ-INV-${DateTime.now().year}-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

      final sale = SaleModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        invoiceNumber: generatedInvoiceNo,
        date: DateTime.now().toString().substring(0, 10),
        customerName: _customerNameController.text.trim().isNotEmpty
            ? _customerNameController.text.trim()
            : 'Walk-in Customer',
        customerMobile: _customerMobileController.text.trim(),
        customerAddress: _customerAddressController.text.trim(),
        customerGst: _customerGstController.text.trim(),
        salesType: _salesType,
        items: List.from(_items),
        grossWeight: totalGrossWeight,
        netWeight: totalNetWeight,
        subtotal: subtotal,
        makingChargesTotal: totalMaking,
        discount: _discount,
        grandTotal: grandTotal,
        paidAmount: _paidAmount,
        balanceAmount: balance,
        paymentStatus: calculatedStatus,
        paymentMode: _paymentMode,
      );

      widget.onSubmit(sale, printInvoice);
    }
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _customerMobileController.dispose();
    _customerAddressController.dispose();
    _customerGstController.dispose();
    _itemNameController.dispose();
    _grossWtController.dispose();
    _netWtController.dispose();
    _rateController.dispose();
    _makingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section A: Customer Details
          _buildSectionHeader('Customer Information'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _customerNameController,
                  label: 'Customer Name *',
                  hint: 'Enter customer name',
                  validator: (val) => val == null || val.trim().isEmpty ? 'Customer name is required' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _customerMobileController,
                  label: 'Mobile Number *',
                  hint: 'Enter 10-digit mobile number',
                  keyboardType: TextInputType.phone,
                  validator: (val) => val == null || val.trim().isEmpty ? 'Mobile number is required' : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _customerAddressController,
                  label: 'Customer Address',
                  hint: 'Enter address details',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _customerGstController,
                  label: 'GST Number (Optional)',
                  hint: 'e.g. 29ABCDE1234F1Z5',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Section B: Jewellery Items Input Form
          _buildSectionHeader('Add Sale Items'),
          const SizedBox(height: 12),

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
                        hint: 'e.g. 22K Gold Antique Bangle',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 1,
                      child: _buildDropdown(
                        label: 'Metal',
                        value: _itemCategory,
                        items: ['Gold', 'Silver'],
                        onChanged: (val) => setState(() => _itemCategory = val),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 1,
                      child: _buildDropdown(
                        label: 'Purity',
                        value: _itemPurity,
                        items: ['24K', '22K', '18K', '14K', '92.5 Silver'],
                        onChanged: (val) => setState(() => _itemPurity = val),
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
                        hint: 'e.g. 15.50',
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildTextField(
                        controller: _netWtController,
                        label: 'Net Wt (g) *',
                        hint: 'e.g. 15.00',
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildTextField(
                        controller: _rateController,
                        label: 'Rate/g (₹) *',
                        hint: 'e.g. 6850',
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildTextField(
                        controller: _makingController,
                        label: 'Making (₹)',
                        hint: 'e.g. 2500',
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
                      'Item Total: ₹ ${_calculatedItemTotal.toStringAsFixed(2)}',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryDark,
                      ),
                    ),
                    GoldGradientButton(
                      text: '+ Add Item To Invoice',
                      width: 180,
                      height: 38,
                      onPressed: _submitNewItem,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Added Sale Items List
          if (_items.isNotEmpty) ...[
            Text(
              'Invoice Items (${_items.length})',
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
              itemCount: _items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, idx) {
                final item = _items[idx];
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
                              item.name,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              'Metal: ${item.category} | Purity: ${item.purity} | Net Wt: ${item.netWeight}g | Rate: ₹${item.ratePerGram}/g | Making: ₹${item.makingCharges}',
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
                          '₹ ${item.amount.toStringAsFixed(2)}',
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
                        onPressed: () => _removeItem(idx),
                        tooltip: 'Remove Item',
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
          const SizedBox(height: 24),

          // Section C: Price Calculations & Payment Details
          _buildSectionHeader('Price & Payment Breakdown'),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              children: [
                _buildSummaryRow('Jewellery Subtotal:', '₹ ${subtotal.toStringAsFixed(2)}'),
                const SizedBox(height: 6),
                _buildSummaryRow('Making & Labour Charges:', '₹ ${totalMaking.toStringAsFixed(2)}'),
                const Divider(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Grand Invoice Total:', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    Text('₹ ${grandTotal.toStringAsFixed(2)}', style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        label: 'Paid Amount (₹)',
                        hint: 'Enter paid amount',
                        keyboardType: TextInputType.number,
                        onChanged: (val) {
                          setState(() {
                            _paidAmount = double.tryParse(val) ?? 0.0;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Payment Mode', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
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
                                value: _paymentMode,
                                isExpanded: true,
                                icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
                                style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                onChanged: (val) {
                                  if (val != null) setState(() => _paymentMode = val);
                                },
                                items: ['Cash', 'UPI', 'Card', 'Bank Transfer']
                                    .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                                    .toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Balance Due:', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text('₹ ${balance.toStringAsFixed(2)}', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: balance > 0 ? AppColors.danger : AppColors.success)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Action Buttons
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
                text: 'Save Sale',
                width: 140,
                height: 44,
                onPressed: () => _submitForm(false),
              ),
              const SizedBox(width: 14),
              GoldGradientButton(
                text: 'Save & Print Invoice',
                width: 190,
                height: 44,
                onPressed: () => _submitForm(true),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.playfairDisplay(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
        Text(value, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
      ],
    );
  }

  Widget _buildTextField({
    TextEditingController? controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          onChanged: onChanged,
          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.textMuted),
            filled: true,
            fillColor: AppColors.sidebarBackground,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.8),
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
