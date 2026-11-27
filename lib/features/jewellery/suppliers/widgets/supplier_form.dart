import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';
import '../models/supplier_model.dart';

class SupplierForm extends StatefulWidget {
  final SupplierModel? initialSupplier;
  final Function(SupplierModel supplier, bool addAnother) onSubmit;
  final VoidCallback onCancel;

  const SupplierForm({
    super.key,
    this.initialSupplier,
    required this.onSubmit,
    required this.onCancel,
  });

  @override
  State<SupplierForm> createState() => _SupplierFormState();
}

class _SupplierFormState extends State<SupplierForm> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _contactController;
  late TextEditingController _mobileController;
  late TextEditingController _altMobileController;
  late TextEditingController _emailController;
  late TextEditingController _gstController;
  late TextEditingController _panController;

  late TextEditingController _address1Controller;
  late TextEditingController _address2Controller;
  late TextEditingController _cityController;
  late TextEditingController _stateController;
  late TextEditingController _pincodeController;
  late TextEditingController _countryController;

  late TextEditingController _bankNameController;
  late TextEditingController _accountHolderController;
  late TextEditingController _accountNumberController;
  late TextEditingController _ifscController;
  late TextEditingController _branchController;

  late TextEditingController _notesController;

  String _type = 'Gold Bullion';
  String _status = 'Active';

  @override
  void initState() {
    super.initState();
    final s = widget.initialSupplier;

    _nameController = TextEditingController(text: s?.supplierName ?? '');
    _contactController = TextEditingController(text: s?.contactPerson ?? '');
    _mobileController = TextEditingController(text: s?.mobileNumber ?? '');
    _altMobileController = TextEditingController(text: s?.altMobileNumber ?? '');
    _emailController = TextEditingController(text: s?.email ?? '');
    _gstController = TextEditingController(text: s?.gstNumber ?? '');
    _panController = TextEditingController(text: s?.panNumber ?? '');

    _address1Controller = TextEditingController(text: s?.addressLine1 ?? '');
    _address2Controller = TextEditingController(text: s?.addressLine2 ?? '');
    _cityController = TextEditingController(text: s?.city ?? 'Bengaluru');
    _stateController = TextEditingController(text: s?.state ?? 'Karnataka');
    _pincodeController = TextEditingController(text: s?.pincode ?? '');
    _countryController = TextEditingController(text: s?.country ?? 'India');

    _bankNameController = TextEditingController(text: s?.bankName ?? '');
    _accountHolderController = TextEditingController(text: s?.accountHolderName ?? '');
    _accountNumberController = TextEditingController(text: s?.accountNumber ?? '');
    _ifscController = TextEditingController(text: s?.ifscCode ?? '');
    _branchController = TextEditingController(text: s?.branchName ?? '');

    _notesController = TextEditingController(text: s?.notes ?? '');

    _type = s?.supplierType ?? 'Gold Bullion';
    _status = s?.status ?? 'Active';
  }

  void _submit(bool addAnother) {
    if (_formKey.currentState!.validate()) {
      final isEdit = widget.initialSupplier != null;
      final supplier = SupplierModel(
        id: isEdit ? widget.initialSupplier!.id : DateTime.now().millisecondsSinceEpoch.toString(),
        supplierId: isEdit ? widget.initialSupplier!.supplierId : 'RJ-SUPP-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
        supplierName: _nameController.text.trim(),
        contactPerson: _contactController.text.trim(),
        supplierType: _type,
        mobileNumber: _mobileController.text.trim(),
        altMobileNumber: _altMobileController.text.trim(),
        email: _emailController.text.trim(),
        gstNumber: _gstController.text.trim(),
        panNumber: _panController.text.trim(),
        addressLine1: _address1Controller.text.trim(),
        addressLine2: _address2Controller.text.trim(),
        city: _cityController.text.trim(),
        state: _stateController.text.trim(),
        pincode: _pincodeController.text.trim(),
        country: _countryController.text.trim(),
        bankName: _bankNameController.text.trim(),
        accountHolderName: _accountHolderController.text.trim(),
        accountNumber: _accountNumberController.text.trim(),
        ifscCode: _ifscController.text.trim(),
        branchName: _branchController.text.trim(),
        notes: _notesController.text.trim(),
        status: _status,
        totalPurchasesCount: isEdit ? widget.initialSupplier!.totalPurchasesCount : 0,
        totalPurchasesAmount: isEdit ? widget.initialSupplier!.totalPurchasesAmount : 0.0,
        outstandingBalance: isEdit ? widget.initialSupplier!.outstandingBalance : 0.0,
        createdDate: isEdit ? widget.initialSupplier!.createdDate : '23 Nov 2026',
      );

      widget.onSubmit(supplier, addAnother);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialSupplier != null;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section A: Supplier Information
          _buildSectionHeader('Section A – Supplier Information'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _nameController,
                  label: 'Supplier Name *',
                  hint: 'Full business/supplier name',
                  validator: (v) => v == null || v.trim().isEmpty ? 'Supplier name is required' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDropdownField(
                  label: 'Supplier Type',
                  value: _type,
                  items: ['Gold Bullion', 'Silver Wholesaler', 'Gemstone', 'Findings', 'Other'],
                  onChanged: (val) => setState(() => _type = val),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _contactController,
                  label: 'Contact Person',
                  hint: 'Manager / Representative name',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _mobileController,
                  label: 'Mobile Number *',
                  hint: '10-digit mobile number',
                  keyboardType: TextInputType.phone,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Mobile number is required';
                    if (v.trim().length < 10) return 'Enter valid 10-digit mobile';
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _altMobileController,
                  label: 'Alternate Mobile',
                  hint: 'Secondary contact number',
                  keyboardType: TextInputType.phone,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _emailController,
                  label: 'Email Address',
                  hint: 'supplier@example.com',
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _gstController,
                  label: 'GST Number',
                  hint: '29AABCS1234F1Z1',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _panController,
                  label: 'PAN Number',
                  hint: 'AABCS1234F',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Section B: Address Information
          _buildSectionHeader('Section B – Address Information'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _address1Controller,
                  label: 'Address Line 1',
                  hint: 'Building / Market locality',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _address2Controller,
                  label: 'Address Line 2',
                  hint: 'Street, Landmark',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _cityController,
                  label: 'City',
                  hint: 'City name',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _stateController,
                  label: 'State',
                  hint: 'State name',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _pincodeController,
                  label: 'Pincode',
                  hint: '6-digit pincode',
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Section C: Bank Information
          _buildSectionHeader('Section C – Bank Information (Confidential)'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _bankNameController,
                  label: 'Bank Name',
                  hint: 'e.g. HDFC Bank, ICICI Bank',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _accountHolderController,
                  label: 'Account Holder Name',
                  hint: 'Beneficiary account name',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _accountNumberController,
                  label: 'Account Number',
                  hint: 'Bank account number',
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _ifscController,
                  label: 'IFSC Code',
                  hint: 'e.g. HDFC0000123',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _branchController,
                  label: 'Branch Name',
                  hint: 'Branch name',
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Section D: Additional Information
          _buildSectionHeader('Section D – Additional Information'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildDropdownField(
                  label: 'Supplier Status',
                  value: _status,
                  items: ['Active', 'Inactive'],
                  onChanged: (val) => setState(() => _status = val),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildTextField(
            controller: _notesController,
            label: 'Supplier Notes / Remarks',
            hint: 'Purity agreements, credit terms, special notes...',
            maxLines: 3,
          ),
          const SizedBox(height: 28),

          // Buttons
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
                text: isEdit ? 'Update Supplier' : 'Save Supplier',
                width: 160,
                height: 44,
                onPressed: () => _submit(false),
              ),
              if (!isEdit) ...[
                const SizedBox(width: 14),
                GoldGradientButton(
                  text: 'Save & Add Another',
                  width: 190,
                  height: 44,
                  onPressed: () => _submit(true),
                ),
              ],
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

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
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
