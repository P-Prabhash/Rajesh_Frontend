import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';

class StaffModel {
  final String id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String role;
  final String status;

  StaffModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.role,
    required this.status,
  });
}

class StaffScreen extends StatefulWidget {
  const StaffScreen({super.key});

  @override
  State<StaffScreen> createState() => _StaffScreenState();
}

class _StaffScreenState extends State<StaffScreen> {
  final List<StaffModel> _staffList = [
    StaffModel(id: '1', name: 'Rajesh System Administrator', username: 'admin', email: 'admin@rajeshjewellery.com', phone: '+919876543210', role: 'Super Admin', status: 'Active'),
    StaffModel(id: '2', name: 'Suresh Kumar', username: 'suresh_billing', email: 'suresh@rajeshjewellery.com', phone: '+919876543211', role: 'Billing Operator', status: 'Active'),
    StaffModel(id: '3', name: 'Anitha Ramesh', username: 'anitha_sales', email: 'anitha@rajeshjewellery.com', phone: '+919876543212', role: 'Sales Executive', status: 'Active'),
    StaffModel(id: '4', name: 'Murugan K', username: 'murugan_vault', email: 'murugan@rajeshjewellery.com', phone: '+919876543213', role: 'Inventory Vault Custodian', status: 'Active'),
  ];

  String _searchQuery = '';

  void _showAddStaffDialog() {
    final nameCtrl = TextEditingController();
    final usernameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    String selectedRole = 'Sales Executive';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Register New Staff Account', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: 440,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Staff Full Name *')),
              const SizedBox(height: 10),
              TextField(controller: usernameCtrl, decoration: const InputDecoration(labelText: 'Username *')),
              const SizedBox(height: 10),
              TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email Address')),
              const SizedBox(height: 10),
              TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Contact Mobile *')),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedRole,
                decoration: const InputDecoration(labelText: 'Role & Module Permissions'),
                items: ['Super Admin', 'Billing Operator', 'Sales Executive', 'Inventory Vault Custodian', 'Pawn Cashier']
                    .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) selectedRole = val;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          GoldGradientButton(
            text: 'Save Staff',
            width: 120,
            height: 38,
            onPressed: () {
              if (nameCtrl.text.isNotEmpty) {
                setState(() {
                  _staffList.add(
                    StaffModel(
                      id: (int.tryParse(_staffList.last.id) ?? 0 + 1).toString(),
                      name: nameCtrl.text.trim(),
                      username: usernameCtrl.text.trim(),
                      email: emailCtrl.text.trim(),
                      phone: phoneCtrl.text.trim(),
                      role: selectedRole,
                      status: 'Active',
                    ),
                  );
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Staff member ${nameCtrl.text} created!'), backgroundColor: AppColors.success),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _staffList.where((s) =>
      s.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      s.username.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      s.role.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Staff Management & Module Access', style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Manage staff accounts, assign operational roles, and enforce security permissions.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              GoldGradientButton(
                text: 'Add Staff Member',
                width: 190,
                height: 42,
                onPressed: _showAddStaffDialog,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Search Input
          SizedBox(
            height: 42,
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Search staff by name, username or role...',
                prefixIcon: const Icon(Icons.search, color: AppColors.primaryMaroon),
                filled: true,
                fillColor: AppColors.cardBackground,
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.borderColor)),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Staff Table
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: DataTable(
              columns: [
                DataColumn(label: Text('Staff Member', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Username', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Contact Mobile', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Assigned Role', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Status', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                DataColumn(label: Text('Actions', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
              ],
              rows: filtered.map((staff) {
                return DataRow(
                  cells: [
                    DataCell(Text(staff.name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryMaroon))),
                    DataCell(Text('@${staff.username}', style: GoogleFonts.poppins())),
                    DataCell(Text(staff.phone, style: GoogleFonts.poppins())),
                    DataCell(
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: Text(staff.role, style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.bold, color: AppColors.primaryMaroon)),
                      ),
                    ),
                    DataCell(
                      Text(staff.status, style: GoogleFonts.poppins(color: AppColors.success, fontWeight: FontWeight.bold)),
                    ),
                    DataCell(
                      IconButton(
                        icon: const Icon(Icons.edit_outlined, size: 18, color: AppColors.primaryMaroon),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Editing staff permissions for ${staff.name}')),
                          );
                        },
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
