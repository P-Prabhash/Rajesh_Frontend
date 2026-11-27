class SupplierModel {
  final String id;
  final String supplierId;
  final String supplierName;
  final String contactPerson;
  final String supplierType; // 'Gold Bullion', 'Silver Wholesaler', 'Gemstone', 'Findings', 'Other'
  final String mobileNumber;
  final String altMobileNumber;
  final String email;
  final String gstNumber;
  final String panNumber;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String pincode;
  final String country;
  final String bankName;
  final String accountHolderName;
  final String accountNumber;
  final String ifscCode;
  final String branchName;
  final String notes;
  final String status; // 'Active' or 'Inactive'
  final int totalPurchasesCount;
  final double totalPurchasesAmount;
  final double outstandingBalance;
  final String createdDate;

  SupplierModel({
    required this.id,
    required this.supplierId,
    required this.supplierName,
    this.contactPerson = '',
    this.supplierType = 'Gold Bullion',
    required this.mobileNumber,
    this.altMobileNumber = '',
    this.email = '',
    this.gstNumber = '',
    this.panNumber = '',
    this.addressLine1 = '',
    this.addressLine2 = '',
    this.city = 'Bengaluru',
    this.state = 'Karnataka',
    this.pincode = '',
    this.country = 'India',
    this.bankName = '',
    this.accountHolderName = '',
    this.accountNumber = '',
    this.ifscCode = '',
    this.branchName = '',
    this.notes = '',
    this.status = 'Active',
    this.totalPurchasesCount = 0,
    this.totalPurchasesAmount = 0.0,
    this.outstandingBalance = 0.0,
    this.createdDate = '23 Nov 2026',
  });

  String get fullAddress {
    final parts = [addressLine1, addressLine2, city, state, pincode, country]
        .where((p) => p.trim().isNotEmpty)
        .toList();
    return parts.isEmpty ? 'N/A' : parts.join(', ');
  }

  String get address => addressLine1.isNotEmpty ? addressLine1 : (fullAddress != 'N/A' ? fullAddress : '');

  factory SupplierModel.fromJson(Map<String, dynamic> json) {
    return SupplierModel(
      id: json['id']?.toString() ?? '',
      supplierId: json['supplier_code']?.toString() ?? json['supplier_id']?.toString() ?? 'RJ-SUPP-${json['id'] ?? 2001}',
      supplierName: json['name']?.toString() ?? json['supplier_name']?.toString() ?? '',
      contactPerson: json['company_name']?.toString() ?? json['contact_person']?.toString() ?? json['contact_name']?.toString() ?? '',
      supplierType: json['supplier_type']?.toString() ?? json['type']?.toString() ?? 'Gold Bullion',
      mobileNumber: json['phone']?.toString() ?? json['mobile_number']?.toString() ?? json['mobile']?.toString() ?? '',
      altMobileNumber: json['alternate_mobile']?.toString() ?? json['alt_mobile_number']?.toString() ?? json['alt_mobile']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      gstNumber: json['gst_number']?.toString() ?? json['gstin']?.toString() ?? '',
      panNumber: json['pan_number']?.toString() ?? json['pan']?.toString() ?? '',
      addressLine1: json['address']?.toString() ?? json['address_line_1']?.toString() ?? '',
      addressLine2: json['address_line_2']?.toString() ?? '',
      city: json['city']?.toString() ?? 'Bengaluru',
      state: json['state']?.toString() ?? 'Karnataka',
      pincode: json['pincode']?.toString() ?? '',
      country: json['country']?.toString() ?? 'India',
      bankName: json['bank_name']?.toString() ?? '',
      accountHolderName: json['account_holder_name']?.toString() ?? '',
      accountNumber: json['account_number']?.toString() ?? '',
      ifscCode: json['ifsc_code']?.toString() ?? '',
      branchName: json['branch_name']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Active',
      totalPurchasesCount: (json['total_purchases_count'] as num?)?.toInt() ?? 1,
      totalPurchasesAmount: (json['total_purchases_amount'] as num?)?.toDouble() ?? 0.0,
      outstandingBalance: (json['outstanding_balance'] as num?)?.toDouble() ?? (json['balance'] as num?)?.toDouble() ?? 0.0,
      createdDate: json['created_at']?.toString() ?? json['created_date']?.toString() ?? '23 Nov 2026',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'supplier_id': supplierId,
      'supplier_name': supplierName,
      'contact_person': contactPerson,
      'supplier_type': supplierType,
      'mobile_number': mobileNumber,
      'alt_mobile_number': altMobileNumber,
      'email': email,
      'gst_number': gstNumber,
      'pan_number': panNumber,
      'address_line_1': addressLine1,
      'address_line_2': addressLine2,
      'city': city,
      'state': state,
      'pincode': pincode,
      'country': country,
      'bank_name': bankName,
      'account_holder_name': accountHolderName,
      'account_number': accountNumber,
      'ifsc_code': ifscCode,
      'branch_name': branchName,
      'notes': notes,
      'status': status,
      'total_purchases_count': totalPurchasesCount,
      'total_purchases_amount': totalPurchasesAmount,
      'outstanding_balance': outstandingBalance,
      'created_date': createdDate,
    };
  }
}
