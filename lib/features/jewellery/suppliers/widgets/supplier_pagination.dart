import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/suppliers_provider.dart';

class SupplierPagination extends StatelessWidget {
  const SupplierPagination({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SuppliersProvider>(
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
                    'Showing $startItem - $endItem of $total suppliers',
                    style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 16),
                  Text('Rows:', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textMuted)),
                  const SizedBox(width: 6),
                  Container(
                    height: 32,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: AppColors.sidebarBackground,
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
                    icon: const Icon(Icons.chevron_left, size: 20),
                    onPressed: currentPage > 1 ? () => provider.setPage(currentPage - 1) : null,
                  ),
                  Text('Page $currentPage of $totalPages', style: GoogleFonts.poppins(fontSize: 12.5, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                  IconButton(
                    icon: const Icon(Icons.chevron_right, size: 20),
                    onPressed: currentPage < totalPages ? () => provider.setPage(currentPage + 1) : null,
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
