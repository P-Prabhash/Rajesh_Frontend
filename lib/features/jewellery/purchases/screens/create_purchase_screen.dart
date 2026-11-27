import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';
import '../../dashboard/providers/jewellery_dashboard_provider.dart';
import '../../inventory/providers/inventory_provider.dart';
import '../../suppliers/providers/suppliers_provider.dart';
import '../models/purchase_item_model.dart';
import '../models/purchase_model.dart';
import '../providers/purchases_provider.dart';
import '../widgets/purchase_calculation_card.dart';
import '../widgets/purchase_item_form.dart';
import '../widgets/supplier_details_form.dart';

class CreatePurchaseScreen extends StatefulWidget {
  final VoidCallback onBack;

  const CreatePurchaseScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<CreatePurchaseScreen> createState() => _CreatePurchaseScreenState();
}

class _CreatePurchaseScreenState extends State<CreatePurchaseScreen> {
  final _formKey = GlobalKey<FormState>();

  // Purchase Config
  String _purchaseType = 'Gold Purchase';
  String _metalType = 'Gold';
  String _paymentMode = 'Cash';
  final _supplierInvoiceNoController = TextEditingController();
  final _referenceNoController = TextEditingController();
  final _notesController = TextEditingController();

  // Supplier Controllers
  final _supplierNameController = TextEditingController();
  final _supplierMobileController = TextEditingController();
  final _supplierAddressController = TextEditingController();
  final _supplierGstController = TextEditingController();

  // Item List
  final List<PurchaseItemModel> _items = [];

  final double _discount = 0.0;
  double _paidAmount = 0.0;

  void _removeItem(int idx) {
    if (_items.isNotEmpty) {
      setState(() {
        _items.removeAt(idx);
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

  void _submitForm(bool printReceipt, PurchasesProvider provider) async {
    if (_formKey.currentState!.validate()) {
      if (_items.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please add at least one item before saving purchase.'),
            backgroundColor: AppColors.danger,
          ),
        );
        return;
      }

      final purchaseNo = 'RJ-PUR-${DateTime.now().year}-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

      final purchase = PurchaseModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        purchaseNumber: purchaseNo,
        purchaseDate: DateTime.now().toString().substring(0, 10),
        supplierName: _supplierNameController.text.trim().isNotEmpty ? _supplierNameController.text.trim() : 'General Supplier',
        supplierMobile: _supplierMobileController.text.trim(),
        supplierAddress: _supplierAddressController.text.trim(),
        supplierGst: _supplierGstController.text.trim(),
        purchaseType: _purchaseType,
        metalType: _metalType,
        supplierInvoiceNumber: _supplierInvoiceNoController.text.trim(),
        referenceNumber: _referenceNoController.text.trim(),
        items: List.from(_items),
        totalGrossWeight: totalGrossWeight,
        totalNetWeight: totalNetWeight,
        subtotal: subtotal,
        makingChargesTotal: totalMaking,
        discount: _discount,
        grandTotal: grandTotal,
        paidAmount: _paidAmount,
        balanceAmount: balance,
        paymentStatus: calculatedStatus,
        paymentMode: _paymentMode,
        notes: _notesController.text.trim(),
      );

      final dashboardProvider = Provider.of<JewelleryDashboardProvider>(context, listen: false);
      final inventoryProvider = Provider.of<InventoryProvider>(context, listen: false);
      final suppliersProvider = Provider.of<SuppliersProvider>(context, listen: false);

      final success = await provider.addPurchase(purchase, onLiveUpdate: () {
        dashboardProvider.fetchDashboardData();
        inventoryProvider.fetchInventory();
        suppliersProvider.fetchSuppliers();
      });

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(printReceipt
                  ? 'Purchase $purchaseNo recorded & receipt sent to printer!'
                  : 'Purchase $purchaseNo saved successfully!'),
              backgroundColor: AppColors.success,
            ),
          );
          widget.onBack();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(provider.errorMessage ?? 'Failed to create purchase.'),
              backgroundColor: AppColors.danger,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PurchasesProvider>(context, listen: false);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Header Bar
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                  onPressed: widget.onBack,
                  tooltip: 'Back to Purchases List',
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Create New Purchase', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    Text('Record new jewellery purchases and supplier transactions.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Section A: Purchase Information
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor, width: 1.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Purchase Information', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Purchase Type', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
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
                                  value: _purchaseType,
                                  isExpanded: true,
                                  icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
                                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                  onChanged: (val) {
                                    if (val != null) setState(() => _purchaseType = val);
                                  },
                                  items: ['Gold Purchase', 'Silver Purchase']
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
                            Text('Metal Type', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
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
                                  value: _metalType,
                                  isExpanded: true,
                                  icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
                                  style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                  onChanged: (val) {
                                    if (val != null) setState(() => _metalType = val);
                                  },
                                  items: ['Gold', 'Silver']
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
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _supplierInvoiceNoController,
                          label: 'Supplier Invoice Number',
                          hint: 'e.g. SBT/26/884',
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildTextField(
                          controller: _referenceNoController,
                          label: 'Reference Number',
                          hint: 'Ref ID / Batch No.',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Section B: Supplier Details
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor, width: 1.2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Supplier Information', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  const SizedBox(height: 12),
                  SupplierDetailsForm(
                    supplierNameController: _supplierNameController,
                    supplierMobileController: _supplierMobileController,
                    supplierAddressController: _supplierAddressController,
                    supplierGstController: _supplierGstController,
                    availableSuppliers: provider.suppliers,
                    onSupplierSelected: (supplier) {
                      _supplierNameController.text = supplier.supplierName;
                      _supplierMobileController.text = supplier.mobileNumber;
                      _supplierAddressController.text = supplier.address;
                      _supplierGstController.text = supplier.gstNumber;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Section C: Items Form
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor, width: 1.2),
              ),
              child: PurchaseItemForm(
                items: _items,
                onAddItem: (newItem) => setState(() => _items.add(newItem)),
                onRemoveItem: (idx) => _removeItem(idx),
              ),
            ),
            const SizedBox(height: 20),

            // Section D: Purchase Calculation Card
            PurchaseCalculationCard(
              totalGrossWeight: totalGrossWeight,
              totalNetWeight: totalNetWeight,
              subtotal: subtotal,
              makingCharges: totalMaking,
              otherCharges: 0.0,
              discount: _discount,
              grandTotal: grandTotal,
              paidAmount: _paidAmount,
              balanceAmount: balance,
            ),
            const SizedBox(height: 20),

            // Payment Input Controls
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor, width: 1.2),
              ),
              child: Row(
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
            ),
            const SizedBox(height: 28),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: widget.onBack,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    side: const BorderSide(color: AppColors.borderColor),
                  ),
                  child: Text('Cancel', style: GoogleFonts.poppins(color: AppColors.textSecondary, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 14),
                GoldGradientButton(
                  text: 'Save Purchase',
                  width: 160,
                  height: 44,
                  onPressed: () => _submitForm(false, provider),
                ),
                const SizedBox(width: 14),
                GoldGradientButton(
                  text: 'Save & Print Receipt',
                  width: 200,
                  height: 44,
                  onPressed: () => _submitForm(true, provider),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    TextEditingController? controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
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
}
