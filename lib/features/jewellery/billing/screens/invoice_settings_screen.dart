import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';

class InvoiceSettingsScreen extends StatefulWidget {
  final VoidCallback onBack;

  const InvoiceSettingsScreen({
    super.key,
    required this.onBack,
  });

  @override
  State<InvoiceSettingsScreen> createState() => _InvoiceSettingsScreenState();
}

class _InvoiceSettingsScreenState extends State<InvoiceSettingsScreen> {
  final _businessNameController = TextEditingController(text: 'Rajesh Jewellery');
  final _addressController = TextEditingController(text: 'Commercial Street, Bengaluru, Karnataka 560001');
  final _mobileController = TextEditingController(text: '+91 98765 43210');
  final _emailController = TextEditingController(text: 'billing@rajeshjewellery.com');
  final _gstController = TextEditingController(text: '29AABCS1234F1Z1');
  final _prefixController = TextEditingController(text: 'RJ-INV-');
  final _termsController = TextEditingController(text: '1. Jewellery sold is verified for 22K/24K hallmark purity.\n2. Returns strictly accepted with original tax invoice within 7 days.');

  @override
  Widget build(BuildContext context) {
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
                tooltip: 'Back to Billing Management',
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Invoice Settings', style: GoogleFonts.playfairDisplay(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Configure invoice headers, GST tax formats, billing prefix and print terms.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(24),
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
                Text('Store Header & Tax Configuration', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: _buildTextField(_businessNameController, 'Business Trade Name', 'Business name')),
                    const SizedBox(width: 16),
                    Expanded(child: _buildTextField(_gstController, 'GSTIN Number', '29AABCS1234F1Z1')),
                    const SizedBox(width: 16),
                    Expanded(child: _buildTextField(_prefixController, 'Invoice Number Prefix', 'RJ-INV-')),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildTextField(_mobileController, 'Contact Mobile Number', 'Phone number')),
                    const SizedBox(width: 16),
                    Expanded(child: _buildTextField(_emailController, 'Billing Email', 'Email address')),
                  ],
                ),
                const SizedBox(height: 12),
                _buildTextField(_addressController, 'Registered Business Address', 'Full store address'),
                const SizedBox(height: 16),

                Text('Terms & Conditions Footer', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const SizedBox(height: 12),
                _buildTextField(_termsController, 'Invoice Print Footer Terms', 'Standard invoice terms and conditions...', maxLines: 4),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: widget.onBack,
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 12),
                    GoldGradientButton(
                      text: 'Save Invoice Settings',
                      width: 200,
                      height: 44,
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Invoice settings saved successfully!'), backgroundColor: AppColors.success),
                        );
                        widget.onBack();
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

  Widget _buildTextField(TextEditingController controller, String label, String hint, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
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
