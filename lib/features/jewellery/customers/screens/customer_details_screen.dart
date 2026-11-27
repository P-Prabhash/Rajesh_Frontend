import 'package:flutter/material.dart';
import '../models/customer_model.dart';
import '../widgets/customer_details_header.dart';
import '../widgets/customer_details_tabs.dart';

class CustomerDetailsScreen extends StatelessWidget {
  final CustomerModel customer;
  final VoidCallback onBack;
  final VoidCallback onEdit;

  const CustomerDetailsScreen({
    super.key,
    required this.customer,
    required this.onBack,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomerDetailsHeader(
            customer: customer,
            onBack: onBack,
            onEdit: onEdit,
          ),
          const SizedBox(height: 20),
          CustomerDetailsTabs(customer: customer),
        ],
      ),
    );
  }
}
