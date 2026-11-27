import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';
import '../models/customer_model.dart';

class CustomerForm extends StatefulWidget {
  final CustomerModel? initialCustomer;
  final Function(CustomerModel customer, bool addAnother) onSubmit;
  final VoidCallback onCancel;

  const CustomerForm({
    super.key,
    this.initialCustomer,
    required this.onSubmit,
    required this.onCancel,
  });

  @override
  State<CustomerForm> createState() => _CustomerFormState();
}

class _CustomerFormState extends State<CustomerForm> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _mobileController;
  late TextEditingController _altMobileController;
  late TextEditingController _aadhaarController;
  late TextEditingController _panController;
  late TextEditingController _addressController;
  late TextEditingController _cityController;
  late TextEditingController _stateController;

  String _status = 'Active';

  @override
  void initState() {
    super.initState();
    final c = widget.initialCustomer;

    _nameController = TextEditingController(text: c?.customerName ?? '');
    _mobileController = TextEditingController(text: c?.mobileNumber ?? '');
    _altMobileController = TextEditingController(text: c?.altMobileNumber ?? '');
    _aadhaarController = TextEditingController(text: c?.aadhaarNumber ?? '');
    _panController = TextEditingController(text: c?.panNumber ?? '');
    _addressController = TextEditingController(text: c?.addressLine1 ?? '');
    _cityController = TextEditingController(text: c?.city ?? 'Bengaluru');
    _stateController = TextEditingController(text: c?.state ?? 'Karnataka');

    _status = c?.status ?? 'Active';
  }

  void _submit(bool addAnother) {
    if (_formKey.currentState!.validate()) {
      final isEdit = widget.initialCustomer != null;
      final customer = CustomerModel(
        id: isEdit ? widget.initialCustomer!.id : DateTime.now().millisecondsSinceEpoch.toString(),
        customerId: isEdit ? widget.initialCustomer!.customerId : 'RJ-CUST-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
        customerName: _nameController.text.trim(),
        mobileNumber: _mobileController.text.trim(),
        altMobileNumber: _altMobileController.text.trim(),
        aadhaarNumber: _aadhaarController.text.trim(),
        panNumber: _panController.text.trim().toUpperCase(),
        addressLine1: _addressController.text.trim(),
        city: _cityController.text.trim(),
        state: _stateController.text.trim(),
        status: _status,
        totalPurchasesAmount: isEdit ? widget.initialCustomer!.totalPurchasesAmount : 0.0,
        totalSalesAmount: isEdit ? widget.initialCustomer!.totalSalesAmount : 0.0,
        outstandingBalance: isEdit ? widget.initialCustomer!.outstandingBalance : 0.0,
        createdDate: isEdit ? widget.initialCustomer!.createdDate : '25 Nov 2026',
      );

      widget.onSubmit(customer, addAnother);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.initialCustomer != null;

    return Container(
      padding: const EdgeInsets.all(22),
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
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Customer Details', style: GoogleFonts.playfairDisplay(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            const SizedBox(height: 18),

            // Full Name *
            _buildTextField(
              controller: _nameController,
              label: 'Full Name *',
              hint: 'Enter customer full name',
              icon: Icons.person_outline,
              validator: (v) => v == null || v.trim().isEmpty ? 'Customer full name is required' : null,
            ),
            const SizedBox(height: 14),

            // Mobile Number * & Alternate Mobile
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _mobileController,
                    label: 'Mobile Number *',
                    hint: 'Enter 10 digit mobile number',
                    icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Mobile number is required';
                      if (v.trim().length < 10) return 'Enter valid 10-digit mobile number';
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _buildTextField(
                    controller: _altMobileController,
                    label: 'Alternate Mobile',
                    hint: 'Enter alternate mobile number',
                    icon: Icons.phone_android_outlined,
                    keyboardType: TextInputType.phone,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Aadhaar Number & PAN Number
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _aadhaarController,
                    label: 'Aadhaar Number',
                    hint: 'Enter 12 digit Aadhaar number',
                    icon: Icons.badge_outlined,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v != null && v.trim().isNotEmpty && v.trim().length != 12) {
                        return 'Aadhaar must be 12 digits';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _buildTextField(
                    controller: _panController,
                    label: 'PAN Number',
                    hint: 'Enter PAN number (e.g. ABCDE1234F)',
                    icon: Icons.credit_card_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Full Residential Address *
            _buildTextField(
              controller: _addressController,
              label: 'Full Residential Address *',
              hint: 'Enter complete address',
              icon: Icons.home_outlined,
              maxLines: 3,
              validator: (v) => v == null || v.trim().isEmpty ? 'Full residential address is required' : null,
            ),
            const SizedBox(height: 14),

            // City & State
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    controller: _cityController,
                    label: 'City',
                    hint: 'Enter city',
                    icon: Icons.location_city_outlined,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _buildTextField(
                    controller: _stateController,
                    label: 'State',
                    hint: 'Enter state',
                    icon: Icons.map_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Form Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: widget.onCancel,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                    side: const BorderSide(color: AppColors.borderColor),
                  ),
                  child: Text('Cancel', style: GoogleFonts.poppins(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 14),
                GoldGradientButton(
                  text: isEdit ? 'Update Customer' : 'Save Customer',
                  width: 160,
                  height: 44,
                  onPressed: () => _submit(false),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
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
            prefixIcon: Icon(icon, size: 18, color: AppColors.primary),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.borderColor)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.8)),
          ),
        ),
      ],
    );
  }
}
