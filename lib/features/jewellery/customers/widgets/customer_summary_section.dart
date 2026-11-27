import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/customers_provider.dart';
import 'customer_summary_card.dart';

class CustomerSummarySection extends StatelessWidget {
  const CustomerSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomersProvider>(
      builder: (context, provider, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            int crossAxisCount = 4;
            if (width < 600) {
              crossAxisCount = 1;
            } else if (width < 1100) {
              crossAxisCount = 2;
            }

            return GridView.count(
              crossAxisCount: crossAxisCount,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: width < 600 ? 2.2 : (width < 1100 ? 1.8 : 1.7),
              children: [
                CustomerSummaryCard(
                  title: 'TOTAL CUSTOMERS',
                  value: '${provider.totalCustomersCount}',
                  icon: Icons.people_outline,
                  description: 'Registered customers',
                ),
                CustomerSummaryCard(
                  title: 'ACTIVE CUSTOMERS',
                  value: '${provider.activeCustomersCount}',
                  icon: Icons.person_outline,
                  description: 'Currently active customers',
                ),
                CustomerSummaryCard(
                  title: 'NEW CUSTOMERS',
                  value: '${provider.newCustomersCount}',
                  icon: Icons.person_add_outlined,
                  description: 'New registrations this period',
                ),
                CustomerSummaryCard(
                  title: 'TOTAL SALES',
                  value: '₹ ${provider.totalSalesGenerated.toStringAsFixed(2)}',
                  icon: Icons.currency_rupee,
                  description: 'Sales generated from customers',
                ),
              ],
            );
          },
        );
      },
    );
  }
}
