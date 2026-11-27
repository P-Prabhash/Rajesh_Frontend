class PaymentRecordModel {
  final String id;
  final String paymentNumber;
  final String referenceNumber;
  final String date;
  final String partyName;
  final String transactionType; // Customer Receipt / Supplier Payment
  final double amount;
  final String paymentMode;
  final String status;

  PaymentRecordModel({
    required this.id,
    required this.paymentNumber,
    this.referenceNumber = '',
    required this.date,
    required this.partyName,
    required this.transactionType,
    required this.amount,
    required this.paymentMode,
    this.status = 'Completed',
  });

  factory PaymentRecordModel.fromJson(Map<String, dynamic> json) {
    return PaymentRecordModel(
      id: json['id']?.toString() ?? '',
      paymentNumber: json['payment_number']?.toString() ?? '',
      referenceNumber: json['reference_number']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      partyName: json['party_name']?.toString() ?? '',
      transactionType: json['transaction_type']?.toString() ?? 'Customer Receipt',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      paymentMode: json['payment_mode']?.toString() ?? 'UPI',
      status: json['status']?.toString() ?? 'Completed',
    );
  }
}
