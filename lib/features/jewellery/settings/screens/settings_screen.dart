import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';
import '../models/settings_model.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Controllers for Business & Tax
  final _businessNameController = TextEditingController();
  final _addressController = TextEditingController();
  final _contactController = TextEditingController();
  final _emailController = TextEditingController();
  final _gstinController = TextEditingController();
  final _currencyCodeController = TextEditingController();
  final _currencySymbolController = TextEditingController();
  final _taxRateController = TextEditingController();
  bool _isTaxEnabled = true;

  // Controllers for Invoice Settings
  final _invoicePrefixController = TextEditingController();
  final _invoiceSuffixController = TextEditingController();
  final _startingNumberController = TextEditingController();
  final _invoiceTermsController = TextEditingController();
  final _invoiceFooterController = TextEditingController();

  // Notification Toggles
  bool _lowStockAlert = true;
  bool _pendingPaymentAlert = true;
  bool _emailNotifications = false;
  bool _smsNotifications = false;

  // Account Profile Controllers
  final _fullNameController = TextEditingController();
  final _accountEmailController = TextEditingController();
  final _accountPhoneController = TextEditingController();

  // Security Controllers
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  final _newUsernameController = TextEditingController();
  final _usernamePasswordController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _obscureUsernamePass = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _populateFields();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _businessNameController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _gstinController.dispose();
    _currencyCodeController.dispose();
    _currencySymbolController.dispose();
    _taxRateController.dispose();
    _invoicePrefixController.dispose();
    _invoiceSuffixController.dispose();
    _startingNumberController.dispose();
    _invoiceTermsController.dispose();
    _invoiceFooterController.dispose();
    _fullNameController.dispose();
    _accountEmailController.dispose();
    _accountPhoneController.dispose();
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _newUsernameController.dispose();
    _usernamePasswordController.dispose();
    super.dispose();
  }

  void _populateFields() {
    final provider = Provider.of<SettingsProvider>(context, listen: false);
    final s = provider.settings;
    final a = provider.account;

    _businessNameController.text = s.businessName;
    _addressController.text = s.address;
    _contactController.text = s.contactNumber;
    _emailController.text = s.email;
    _gstinController.text = s.gstin;
    _currencyCodeController.text = s.currencyCode;
    _currencySymbolController.text = s.currencySymbol;
    _taxRateController.text = s.taxRate.toStringAsFixed(2);
    _isTaxEnabled = s.isTaxEnabled;

    _invoicePrefixController.text = s.invoicePrefix;
    _invoiceSuffixController.text = s.invoiceSuffix;
    _startingNumberController.text = s.startingNumber.toString();
    _invoiceTermsController.text = s.invoiceTerms;
    _invoiceFooterController.text = s.invoiceFooter;

    _lowStockAlert = s.lowStockAlert;
    _pendingPaymentAlert = s.pendingPaymentAlert;
    _emailNotifications = s.emailNotifications;
    _smsNotifications = s.smsNotifications;

    _fullNameController.text = a.fullName;
    _accountEmailController.text = a.email;
    _accountPhoneController.text = a.phone;
    _newUsernameController.text = a.username;
  }

  Future<void> _saveSystemSettings(SettingsProvider provider) async {
    final updatedSettings = SettingsModel(
      businessName: _businessNameController.text.trim(),
      address: _addressController.text.trim(),
      contactNumber: _contactController.text.trim(),
      email: _emailController.text.trim(),
      gstin: _gstinController.text.trim(),
      currencyCode: _currencyCodeController.text.trim(),
      currencySymbol: _currencySymbolController.text.trim(),
      taxRate: double.tryParse(_taxRateController.text) ?? 3.0,
      isTaxEnabled: _isTaxEnabled,
      invoicePrefix: _invoicePrefixController.text.trim(),
      invoiceSuffix: _invoiceSuffixController.text.trim(),
      startingNumber: int.tryParse(_startingNumberController.text) ?? 1001,
      invoiceTerms: _invoiceTermsController.text.trim(),
      invoiceFooter: _invoiceFooterController.text.trim(),
      lowStockAlert: _lowStockAlert,
      pendingPaymentAlert: _pendingPaymentAlert,
      emailNotifications: _emailNotifications,
      smsNotifications: _smsNotifications,
    );

    final success = await provider.updateSettings(updatedSettings);
    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('System settings saved to MySQL database successfully.'),
            backgroundColor: AppColors.success,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to save settings: ${provider.errorMessage ?? "Error"}'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    }
  }

  Future<void> _saveAccountProfile(SettingsProvider provider) async {
    final updatedAccount = AccountModel(
      fullName: _fullNameController.text.trim(),
      email: _accountEmailController.text.trim(),
      phone: _accountPhoneController.text.trim(),
    );

    final success = await provider.updateAccountSettings(updatedAccount);
    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account profile updated successfully.'),
            backgroundColor: AppColors.success,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.errorMessage ?? 'Update failed.'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    }
  }

  Future<void> _changePassword(SettingsProvider provider) async {
    if (_newPasswordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('New password and confirm password do not match.'),
          backgroundColor: AppColors.danger,
        ),
      );
      return;
    }

    final success = await provider.changePassword(
      currentPassword: _currentPasswordController.text,
      newPassword: _newPasswordController.text,
      confirmPassword: _confirmPasswordController.text,
    );

    if (mounted) {
      if (success) {
        _currentPasswordController.clear();
        _newPasswordController.clear();
        _confirmPasswordController.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Password updated successfully in database!'),
            backgroundColor: AppColors.success,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.errorMessage ?? 'Password change failed.'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    }
  }

  Future<void> _changeUsername(SettingsProvider provider) async {
    final success = await provider.changeUsername(
      newUsername: _newUsernameController.text.trim(),
      password: _usernamePasswordController.text,
    );

    if (mounted) {
      if (success) {
        _usernamePasswordController.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Username updated to ${_newUsernameController.text.trim()}!'),
            backgroundColor: AppColors.success,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.errorMessage ?? 'Username change failed.'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, provider, child) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Area
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'System Configuration & Settings',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Enterprise branding, GST tax rates, invoice templates, and account security.',
                        style: GoogleFonts.poppins(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await provider.fetchAllSettings();
                      _populateFields();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    ),
                    icon: const Icon(Icons.refresh, size: 18, color: Colors.white),
                    label: Text('Sync Settings', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Tab Bar Navigation
              Container(
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.borderColor, width: 1.2),
                ),
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  labelColor: AppColors.primaryDark,
                  unselectedLabelColor: AppColors.textSecondary,
                  indicatorColor: AppColors.primary,
                  indicatorWeight: 3,
                  labelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold),
                  unselectedLabelStyle: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500),
                  tabs: const [
                    Tab(icon: Icon(Icons.storefront_outlined, size: 18), text: 'Business & Tax'),
                    Tab(icon: Icon(Icons.receipt_long_outlined, size: 18), text: 'Invoice Template'),
                    Tab(icon: Icon(Icons.notifications_active_outlined, size: 18), text: 'Notifications'),
                    Tab(icon: Icon(Icons.person_outline, size: 18), text: 'Account Profile'),
                    Tab(icon: Icon(Icons.lock_outline, size: 18), text: 'Security & Password'),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Tab Views Container
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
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
                child: SizedBox(
                  height: 520,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      // Tab 1: Business & Tax
                      _buildBusinessTab(provider),
                      // Tab 2: Invoice Template
                      _buildInvoiceTab(provider),
                      // Tab 3: Notifications
                      _buildNotificationsTab(provider),
                      // Tab 4: Account Profile
                      _buildAccountTab(provider),
                      // Tab 5: Security & Password
                      _buildSecurityTab(provider),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // 1. Business & Tax Configuration Tab
  Widget _buildBusinessTab(SettingsProvider provider) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Enterprise & GST Tax Configuration', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          Text('Configure enterprise trade details, GSTIN registration, and default tax rates.', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildTextField(_businessNameController, 'Business Trade Name *', 'e.g. Rajesh Jewellery')),
              const SizedBox(width: 16),
              Expanded(child: _buildTextField(_gstinController, 'GSTIN Registration', '33AAAAA0000A1Z5')),
            ],
          ),
          const SizedBox(height: 14),
          _buildTextField(_addressController, 'Registered Address', 'Main Market Road, Chennai'),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _buildTextField(_contactController, 'Contact Phone Number', '+919876543210')),
              const SizedBox(width: 16),
              Expanded(child: _buildTextField(_emailController, 'Business Email', 'info@rajeshjewellery.com')),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _buildTextField(_currencyCodeController, 'Currency Code', 'INR')),
              const SizedBox(width: 16),
              Expanded(child: _buildTextField(_currencySymbolController, 'Currency Symbol', '₹')),
              const SizedBox(width: 16),
              Expanded(child: _buildTextField(_taxRateController, 'GST Tax Rate (%)', '3.00')),
              const SizedBox(width: 16),
              Expanded(
                child: Material(
                  color: Colors.transparent,
                  child: SwitchListTile(
                    title: Text('Enable GST Tax', style: GoogleFonts.poppins(fontSize: 12.5, fontWeight: FontWeight.bold)),
                    value: _isTaxEnabled,
                    activeColor: AppColors.primary,
                    onChanged: (val) => setState(() => _isTaxEnabled = val),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerRight,
            child: GoldGradientButton(
              text: 'Save Business & Tax Settings',
              width: 240,
              height: 44,
              onPressed: () => _saveSystemSettings(provider),
            ),
          ),
        ],
      ),
    );
  }

  // 2. Invoice Template Configuration Tab
  Widget _buildInvoiceTab(SettingsProvider provider) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Invoice & Print Template Configuration', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          Text('Customize invoice numbering prefix, footer messages, terms, and thermal print headers.', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildTextField(_invoicePrefixController, 'Invoice Prefix', 'RJ-INV-')),
              const SizedBox(width: 16),
              Expanded(child: _buildTextField(_invoiceSuffixController, 'Invoice Suffix', 'e.g. -2026')),
              const SizedBox(width: 16),
              Expanded(child: _buildTextField(_startingNumberController, 'Next Starting Number', '1001')),
            ],
          ),
          const SizedBox(height: 14),
          _buildTextField(_invoiceTermsController, 'Terms & Conditions', '1. Goods once sold can be exchanged within 7 days.', maxLines: 3),
          const SizedBox(height: 14),
          _buildTextField(_invoiceFooterController, 'Invoice Footer Message', 'Thank you for shopping at Rajesh Jewellery!'),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerRight,
            child: GoldGradientButton(
              text: 'Save Invoice Template',
              width: 220,
              height: 44,
              onPressed: () => _saveSystemSettings(provider),
            ),
          ),
        ],
      ),
    );
  }

  // 3. Notification Preferences Tab
  Widget _buildNotificationsTab(SettingsProvider provider) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('System Alert & Notification Preferences', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          Text('Configure low stock thresholds, payment due alerts, and automated customer SMS/email receipts.', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          Material(
            color: Colors.transparent,
            child: SwitchListTile(
              title: Text('Low Stock Alerts', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold)),
              subtitle: Text('Notify on dashboard when stock falls below minimum alert level.', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
              value: _lowStockAlert,
              activeColor: AppColors.primary,
              onChanged: (val) => setState(() => _lowStockAlert = val),
            ),
          ),
          const Divider(color: AppColors.borderColor),
          Material(
            color: Colors.transparent,
            child: SwitchListTile(
              title: Text('Pending Payment Due Alerts', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold)),
              subtitle: Text('Alert on unpaid sales invoice balances.', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
              value: _pendingPaymentAlert,
              activeColor: AppColors.primary,
              onChanged: (val) => setState(() => _pendingPaymentAlert = val),
            ),
          ),
          const Divider(color: AppColors.borderColor),
          Material(
            color: Colors.transparent,
            child: SwitchListTile(
              title: Text('Automated Email Notifications', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold)),
              subtitle: Text('Send digital PDF invoice receipts to customer email.', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
              value: _emailNotifications,
              activeColor: AppColors.primary,
              onChanged: (val) => setState(() => _emailNotifications = val),
            ),
          ),
          const Divider(color: AppColors.borderColor),
          Material(
            color: Colors.transparent,
            child: SwitchListTile(
              title: Text('Automated SMS Receipts', style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold)),
              subtitle: Text('Send transaction SMS confirmation via SMS gateway.', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
              value: _smsNotifications,
              activeColor: AppColors.primary,
              onChanged: (val) => setState(() => _smsNotifications = val),
            ),
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerRight,
            child: GoldGradientButton(
              text: 'Save Notification Preferences',
              width: 250,
              height: 44,
              onPressed: () => _saveSystemSettings(provider),
            ),
          ),
        ],
      ),
    );
  }

  // 4. Account Profile Tab
  Widget _buildAccountTab(SettingsProvider provider) {
    final a = provider.account;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Administrator Account Profile', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          Text('Manage administrator name, email address, contact mobile, and role permissions.', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _buildTextField(_fullNameController, 'Full Name *', 'Rajesh System Administrator')),
              const SizedBox(width: 16),
              Expanded(child: _buildTextField(_accountEmailController, 'Email Address *', 'admin@rajeshjewellery.com')),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _buildTextField(_accountPhoneController, 'Contact Mobile *', '+919876543210')),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Assigned Role', style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                    const SizedBox(height: 4),
                    Container(
                      height: 42,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: AppColors.sidebarBackground,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.borderColor),
                      ),
                      alignment: Alignment.centerLeft,
                      child: Text(a.role.toUpperCase(), style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerRight,
            child: GoldGradientButton(
              text: 'Save Account Profile',
              width: 220,
              height: 44,
              onPressed: () => _saveAccountProfile(provider),
            ),
          ),
        ],
      ),
    );
  }

  // 5. Security, Password & Username Changes Tab
  Widget _buildSecurityTab(SettingsProvider provider) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Security & Password Credentials', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          Text('Update system login password or change administrative username.', style: GoogleFonts.poppins(fontSize: 12.5, color: AppColors.textSecondary)),
          const SizedBox(height: 20),

          // Change Password Box
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.sidebarBackground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Change Account Password', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                const SizedBox(height: 12),
                _buildPasswordField(_currentPasswordController, 'Current Password', _obscureCurrent, () => setState(() => _obscureCurrent = !_obscureCurrent)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(child: _buildPasswordField(_newPasswordController, 'New Password', _obscureNew, () => setState(() => _obscureNew = !_obscureNew))),
                    const SizedBox(width: 14),
                    Expanded(child: _buildPasswordField(_confirmPasswordController, 'Confirm New Password', _obscureConfirm, () => setState(() => _obscureConfirm = !_obscureConfirm))),
                  ],
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerRight,
                  child: GoldGradientButton(
                    text: 'Update Password',
                    width: 180,
                    height: 40,
                    onPressed: () => _changePassword(provider),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Change Username Box
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.sidebarBackground,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Change Username', style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryDark)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(child: _buildTextField(_newUsernameController, 'New Username', 'e.g. admin')),
                    const SizedBox(width: 14),
                    Expanded(child: _buildPasswordField(_usernamePasswordController, 'Current Password (To Confirm)', _obscureUsernamePass, () => setState(() => _obscureUsernamePass = !_obscureUsernamePass))),
                  ],
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerRight,
                  child: GoldGradientButton(
                    text: 'Update Username',
                    width: 180,
                    height: 40,
                    onPressed: () => _changeUsername(provider),
                  ),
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

  Widget _buildPasswordField(TextEditingController controller, String label, bool obscureText, VoidCallback onToggle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: 'Enter password',
            hintStyle: GoogleFonts.poppins(fontSize: 12, color: AppColors.textMuted),
            filled: true,
            fillColor: AppColors.cardBackground,
            suffixIcon: IconButton(
              icon: Icon(obscureText ? Icons.visibility_off : Icons.visibility, color: AppColors.primary, size: 18),
              onPressed: onToggle,
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.borderColor)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.8)),
          ),
        ),
      ],
    );
  }
}
