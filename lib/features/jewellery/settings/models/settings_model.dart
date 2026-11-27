class SettingsModel {
  final String businessName;
  final String address;
  final String contactNumber;
  final String email;
  final String gstin;
  final String currencyCode;
  final String currencySymbol;
  final double taxRate;
  final bool isTaxEnabled;
  final String invoicePrefix;
  final String invoiceSuffix;
  final int startingNumber;
  final String invoiceTerms;
  final String invoiceFooter;
  final bool lowStockAlert;
  final bool pendingPaymentAlert;
  final bool emailNotifications;
  final bool smsNotifications;

  SettingsModel({
    this.businessName = 'Rajesh Jewellery',
    this.address = 'Main Market Road, Chennai, Tamil Nadu, India',
    this.contactNumber = '+919876543210',
    this.email = 'info@rajeshjewellery.com',
    this.gstin = '33AAAAA0000A1Z5',
    this.currencyCode = 'INR',
    this.currencySymbol = '₹',
    this.taxRate = 3.0,
    this.isTaxEnabled = true,
    this.invoicePrefix = 'RJ-INV-',
    this.invoiceSuffix = '',
    this.startingNumber = 1001,
    this.invoiceTerms = '1. Goods once sold can be exchanged within 7 days with original invoice.\n2. Making charges are non-refundable.\n3. All disputes subject to local jurisdiction.',
    this.invoiceFooter = 'Thank you for shopping at Rajesh Jewellery!',
    this.lowStockAlert = true,
    this.pendingPaymentAlert = true,
    this.emailNotifications = false,
    this.smsNotifications = false,
  });

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    final business = json['business'] ?? {};
    final tax = json['tax'] ?? {};
    final invoice = json['invoice'] ?? {};
    final notif = json['notifications'] ?? {};

    return SettingsModel(
      businessName: business['business_name']?.toString() ?? 'Rajesh Jewellery',
      address: business['address']?.toString() ?? 'Main Market Road, Chennai, Tamil Nadu, India',
      contactNumber: business['contact_number']?.toString() ?? '+919876543210',
      email: business['email']?.toString() ?? 'info@rajeshjewellery.com',
      gstin: business['gstin']?.toString() ?? '33AAAAA0000A1Z5',
      currencyCode: business['currency_code']?.toString() ?? 'INR',
      currencySymbol: business['currency_symbol']?.toString() ?? '₹',
      taxRate: double.tryParse(tax['tax_rate']?.toString() ?? '3.0') ?? 3.0,
      isTaxEnabled: tax['is_enabled']?.toString() == '1' || tax['is_enabled'] == true,
      invoicePrefix: invoice['prefix']?.toString() ?? 'RJ-INV-',
      invoiceSuffix: invoice['suffix']?.toString() ?? '',
      startingNumber: (invoice['starting_number'] as num?)?.toInt() ?? 1001,
      invoiceTerms: invoice['terms_and_conditions']?.toString() ?? '1. Goods once sold can be exchanged within 7 days with original invoice.',
      invoiceFooter: invoice['footer_text']?.toString() ?? 'Thank you for shopping at Rajesh Jewellery!',
      lowStockAlert: notif['low_stock_alert']?.toString() == '1' || notif['low_stock_alert'] == true,
      pendingPaymentAlert: notif['pending_payment_alert']?.toString() == '1' || notif['pending_payment_alert'] == true,
      emailNotifications: notif['email_notifications']?.toString() == '1' || notif['email_notifications'] == true,
      smsNotifications: notif['sms_notifications']?.toString() == '1' || notif['sms_notifications'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "business": {
        "business_name": businessName,
        "address": address,
        "contact_number": contactNumber,
        "email": email,
        "gstin": gstin,
        "currency_code": currencyCode,
        "currency_symbol": currencySymbol
      },
      "tax": {
        "tax_name": "GST",
        "tax_rate": taxRate.toStringAsFixed(2),
        "is_enabled": isTaxEnabled ? 1 : 0
      },
      "invoice": {
        "prefix": invoicePrefix,
        "suffix": invoiceSuffix,
        "starting_number": startingNumber,
        "terms_and_conditions": invoiceTerms,
        "footer_text": invoiceFooter
      },
      "notifications": {
        "low_stock_alert": lowStockAlert ? 1 : 0,
        "pending_payment_alert": pendingPaymentAlert ? 1 : 0,
        "email_notifications": emailNotifications ? 1 : 0,
        "sms_notifications": smsNotifications ? 1 : 0
      }
    };
  }
}

class AccountModel {
  final int id;
  final String username;
  final String email;
  final String fullName;
  final String phone;
  final String role;
  final String status;

  AccountModel({
    this.id = 1,
    this.username = 'admin',
    this.email = 'admin@rajeshjewellery.com',
    this.fullName = 'Rajesh System Administrator',
    this.phone = '+919876543210',
    this.role = 'super_admin',
    this.status = 'active',
  });

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      id: (json['id'] as num?)?.toInt() ?? 1,
      username: json['username']?.toString() ?? 'admin',
      email: json['email']?.toString() ?? 'admin@rajeshjewellery.com',
      fullName: json['full_name']?.toString() ?? json['fullName']?.toString() ?? 'Rajesh System Administrator',
      phone: json['phone']?.toString() ?? '+919876543210',
      role: json['role']?.toString() ?? 'super_admin',
      status: json['status']?.toString() ?? 'active',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'email': email,
      'phone': phone,
    };
  }
}
