import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../models/customer_model.dart';
import '../providers/customers_provider.dart';
import '../widgets/customer_form.dart';

class AddCustomerScreen extends StatelessWidget {
  final CustomerModel? customerToEdit;
  final VoidCallback onBack;

  const AddCustomerScreen({
    super.key,
    this.customerToEdit,
    required this.onBack,
  });

  Future<void> _handleBack(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.borderColor),
        ),
        title: Text('Discard Unsaved Changes?', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.textPrimary)),
        content: Text('Are you sure you want to go back? Any entered customer information will be discarded.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Stay on Page', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: Text('Discard & Leave', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      onBack();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CustomersProvider>(context, listen: false);
    final isEdit = customerToEdit != null;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
                onPressed: () => _handleBack(context),
                tooltip: 'Back to Customers List',
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEdit ? 'Edit Customer' : 'Add New Customer',
                    style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isEdit ? 'Update registered customer details and identity verification.' : 'Create a new customer with personal and identification details.',
                    style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Two-Column Layout on Desktop / Stacked on Mobile
          LayoutBuilder(
            builder: (context, constraints) {
              final isDesktop = constraints.maxWidth >= 900;

              return isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left Column: Customer Form
                        Expanded(
                          flex: 12,
                          child: CustomerForm(
                            initialCustomer: customerToEdit,
                            onSubmit: (customer, addAnother) async {
                              if (isEdit) {
                                await provider.updateCustomer(customer);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Customer ${customer.customerName} updated successfully!'), backgroundColor: AppColors.success),
                                  );
                                  onBack();
                                }
                              } else {
                                await provider.addCustomer(customer);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Customer ${customer.customerName} registered successfully!'), backgroundColor: AppColors.success),
                                  );
                                  if (!addAnother) {
                                    onBack();
                                  }
                                }
                              }
                            },
                            onCancel: () => _handleBack(context),
                          ),
                        ),
                        const SizedBox(width: 20),

                        // Right Column: Validation Rules & Note
                        Expanded(
                          flex: 7,
                          child: Column(
                            children: [
                              _buildValidationRulesCard(),
                              const SizedBox(height: 20),
                              _buildNoteCard(),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        CustomerForm(
                          initialCustomer: customerToEdit,
                          onSubmit: (customer, addAnother) async {
                            if (isEdit) {
                              await provider.updateCustomer(customer);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Customer ${customer.customerName} updated successfully!'), backgroundColor: AppColors.success),
                                );
                                onBack();
                              }
                            } else {
                              await provider.addCustomer(customer);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Customer ${customer.customerName} registered successfully!'), backgroundColor: AppColors.success),
                                );
                                if (!addAnother) {
                                  onBack();
                                }
                              }
                            }
                          },
                          onCancel: () => _handleBack(context),
                        ),
                        const SizedBox(height: 20),
                        _buildValidationRulesCard(),
                        const SizedBox(height: 20),
                        _buildNoteCard(),
                      ],
                    );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildValidationRulesCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.verified_user_outlined, size: 20, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                'Validation Rules',
                style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 14),
          _buildRuleRow('Customer Name is required.'),
          _buildRuleRow('Mobile Number must be 10 digits and unique.'),
          _buildRuleRow('Aadhaar Number must be 12 digits (optional) and unique.'),
          _buildRuleRow('PAN Number must be in valid format (optional).'),
          _buildRuleRow('Full Residential Address is required.'),
        ],
      ),
    );
  }

  Widget _buildRuleRow(String rule) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, size: 16, color: AppColors.success),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              rule,
              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8ED),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor, width: 1.2),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 20, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Note',
                  style: GoogleFonts.playfairDisplay(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  'Mobile number is used as the primary identifier for the customer and must be unique across all jewellery and pawn records.',
                  style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
