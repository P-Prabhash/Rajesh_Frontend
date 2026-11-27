class CustomerModel {
  final String id;
  final String customerId;
  final String customerName;
  final String mobileNumber;
  final String altMobileNumber;
  final String aadhaarNumber;
  final String panNumber;
  final String email;
  final String dateOfBirth;
  final String gender;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String pincode;
  final String gstNumber;
  final String notes;
  final String status; // 'Active' or 'Inactive'
  final double totalPurchasesAmount;
  final double totalSalesAmount;
  final double outstandingBalance;
  final String createdDate;

  CustomerModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.mobileNumber,
    this.altMobileNumber = '',
    this.aadhaarNumber = '',
    this.panNumber = '',
    this.email = '',
    this.dateOfBirth = '',
    this.gender = 'Unspecified',
    this.addressLine1 = '',
    this.addressLine2 = '',
    this.city = 'Bengaluru',
    this.state = 'Karnataka',
    this.pincode = '',
    this.gstNumber = '',
    this.notes = '',
    this.status = 'Active',
    this.totalPurchasesAmount = 0.0,
    this.totalSalesAmount = 0.0,
    this.outstandingBalance = 0.0,
    this.createdDate = '23 Nov 2026',
  });

  String get fullAddress {
    final parts = [addressLine1, addressLine2, city, state, pincode]
        .where((p) => p.trim().isNotEmpty)
        .toList();
    return parts.isEmpty ? 'N/A' : parts.join(', ');
  }

  String get address => addressLine1.isNotEmpty ? addressLine1 : (fullAddress != 'N/A' ? fullAddress : '');

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id']?.toString() ?? '',
      customerId: json['customer_code']?.toString() ?? json['customer_id']?.toString() ?? 'RJ-CUST-${json['id'] ?? 1001}',
      customerName: json['name']?.toString() ?? json['customer_name']?.toString() ?? '',
      mobileNumber: json['phone']?.toString() ?? json['mobile_number']?.toString() ?? json['mobile']?.toString() ?? '',
      altMobileNumber: json['alternate_mobile']?.toString() ?? json['alt_mobile_number']?.toString() ?? json['alt_mobile']?.toString() ?? '',
      aadhaarNumber: json['aadhaar_number']?.toString() ?? json['aadhaar']?.toString() ?? '',
      panNumber: json['pan_number']?.toString() ?? json['pan']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      dateOfBirth: json['date_of_birth']?.toString() ?? json['dob']?.toString() ?? '',
      gender: json['gender']?.toString() ?? 'Unspecified',
      addressLine1: json['address']?.toString() ?? json['address_line_1']?.toString() ?? '',
      addressLine2: json['address_line_2']?.toString() ?? '',
      city: json['city']?.toString() ?? 'Bengaluru',
      state: json['state']?.toString() ?? 'Karnataka',
      pincode: json['pincode']?.toString() ?? '',
      gstNumber: json['gst_number']?.toString() ?? json['gstin']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      status: json['status']?.toString() ?? 'Active',
      totalPurchasesAmount: (json['total_purchases_amount'] as num?)?.toDouble() ?? 0.0,
      totalSalesAmount: (json['total_sales_amount'] as num?)?.toDouble() ?? (json['total_sales'] as num?)?.toDouble() ?? 0.0,
      outstandingBalance: (json['outstanding_balance'] as num?)?.toDouble() ?? (json['balance'] as num?)?.toDouble() ?? 0.0,
      createdDate: json['created_at']?.toString() ?? json['created_date']?.toString() ?? '23 Nov 2026',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer_id': customerId,
      'customer_name': customerName,
      'mobile_number': mobileNumber,
      'alt_mobile_number': altMobileNumber,
      'aadhaar_number': aadhaarNumber,
      'pan_number': panNumber,
      'email': email,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'address_line_1': addressLine1,
      'address_line_2': addressLine2,
      'city': city,
      'state': state,
      'pincode': pincode,
      'gst_number': gstNumber,
      'notes': notes,
      'status': status,
      'total_purchases_amount': totalPurchasesAmount,
      'total_sales_amount': totalSalesAmount,
      'outstanding_balance': outstandingBalance,
      'created_date': createdDate,
    };
  }
}
