import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/customers_provider.dart';

class CustomerPagination extends StatelessWidget {
  const CustomerPagination({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomersProvider>(
      builder: (context, provider, child) {
        final total = provider.totalRecords;
        final currentPage = provider.currentPage;
        final totalPages = provider.totalPages;
        final pageSize = provider.pageSize;

        final startItem = total == 0 ? 0 : (currentPage - 1) * pageSize + 1;
        final endItem = (currentPage * pageSize) > total ? total : (currentPage * pageSize);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Page info & Size selector
              Row(
                children: [
                  Text(
                    'Showing $startItem to $endItem of $total entries',
                    style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 16),
                  Text('Per page:', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
                  const SizedBox(width: 6),
                  Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: AppColors.borderColor),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        value: pageSize,
                        style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        onChanged: (val) {
                          if (val != null) provider.setPageSize(val);
                        },
                        items: [10, 20, 50, 100]
                            .map((size) => DropdownMenuItem(value: size, child: Text('$size')))
                            .toList(),
                      ),
                    ),
                  ),
                ],
              ),

              // Page Controls
              Row(
                children: [
                  IconButton(
                    tooltip: 'First Page',
                    icon: const Icon(Icons.first_page, size: 20, color: AppColors.textPrimary),
                    onPressed: currentPage > 1 ? () => provider.setPage(1) : null,
                  ),
                  IconButton(
                    tooltip: 'Previous Page',
                    icon: const Icon(Icons.chevron_left, size: 20, color: AppColors.textPrimary),
                    onPressed: currentPage > 1 ? () => provider.setPage(currentPage - 1) : null,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text('Page $currentPage of $totalPages', style: GoogleFonts.poppins(fontSize: 12.5, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  ),
                  IconButton(
                    tooltip: 'Next Page',
                    icon: const Icon(Icons.chevron_right, size: 20, color: AppColors.textPrimary),
                    onPressed: currentPage < totalPages ? () => provider.setPage(currentPage + 1) : null,
                  ),
                  IconButton(
                    tooltip: 'Last Page',
                    icon: const Icon(Icons.last_page, size: 20, color: AppColors.textPrimary),
                    onPressed: currentPage < totalPages ? () => provider.setPage(totalPages) : null,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
