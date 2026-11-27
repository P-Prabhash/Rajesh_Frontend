class BillingInvoiceModel {
  final String id;
  final String invoiceNumber;
  final String invoiceDate;
  final String customerName;
  final double grandTotal;
  final String paymentStatus;

  BillingInvoiceModel({
    required this.id,
    required this.invoiceNumber,
    required this.invoiceDate,
    required this.customerName,
    required this.grandTotal,
    required this.paymentStatus,
  });

  factory BillingInvoiceModel.fromJson(Map<String, dynamic> json) {
    return BillingInvoiceModel(
      id: json['id']?.toString() ?? '',
      invoiceNumber: json['invoice_number']?.toString() ?? '',
      invoiceDate: json['invoice_date']?.toString() ?? '',
      customerName: json['customer_name']?.toString() ?? '',
      grandTotal: (json['grand_total'] as num?)?.toDouble() ?? 0.0,
      paymentStatus: json['payment_status']?.toString() ?? 'Paid',
    );
  }
}
