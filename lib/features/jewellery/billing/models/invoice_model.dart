class InvoiceItemModel {
  final String id;
  final String itemName;
  final String itemCode;
  final String metalType;
  final String purity;
  final double grossWeight;
  final double stoneWeight;
  final double netWeight;
  final int quantity;
  final double ratePerGram;
  final double makingCharges;
  final double taxAmount;
  final double totalAmount;

  InvoiceItemModel({
    required this.id,
    required this.itemName,
    required this.itemCode,
    required this.metalType,
    required this.purity,
    required this.grossWeight,
    this.stoneWeight = 0.0,
    required this.netWeight,
    this.quantity = 1,
    required this.ratePerGram,
    this.makingCharges = 0.0,
    this.taxAmount = 0.0,
    required this.totalAmount,
  });

  factory InvoiceItemModel.fromJson(Map<String, dynamic> json) {
    return InvoiceItemModel(
      id: json['id']?.toString() ?? '',
      itemName: json['item_name']?.toString() ?? json['name']?.toString() ?? 'Jewellery Item',
      itemCode: json['item_code']?.toString() ?? json['code']?.toString() ?? 'RJ-ITM',
      metalType: json['metal_type']?.toString() ?? 'Gold',
      purity: json['purity']?.toString() ?? '22K',
      grossWeight: double.tryParse(json['gross_weight']?.toString() ?? '0') ?? 0.0,
      stoneWeight: double.tryParse(json['stone_weight']?.toString() ?? '0') ?? 0.0,
      netWeight: double.tryParse(json['net_weight']?.toString() ?? '0') ?? 0.0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      ratePerGram: double.tryParse(json['rate']?.toString() ?? json['rate_per_gram']?.toString() ?? '0') ?? 0.0,
      makingCharges: double.tryParse(json['making_charge']?.toString() ?? json['making_charges']?.toString() ?? '0') ?? 0.0,
      taxAmount: double.tryParse(json['tax_amount']?.toString() ?? '0') ?? 0.0,
      totalAmount: double.tryParse(json['total_price']?.toString() ?? json['total_amount']?.toString() ?? '0') ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'item_name': itemName,
      'item_code': itemCode,
      'metal_type': metalType,
      'purity': purity,
      'gross_weight': grossWeight,
      'stone_weight': stoneWeight,
      'net_weight': netWeight,
      'quantity': quantity,
      'rate_per_gram': ratePerGram,
      'making_charges': makingCharges,
      'tax_amount': taxAmount,
      'total_amount': totalAmount,
    };
  }
}

class InvoiceModel {
  final String id;
  final String invoiceNumber;
  final String invoiceDate;
  final String invoiceStatus; // 'Confirmed' or 'Cancelled'

  final String customerId;
  final String customerName;
  final String customerMobile;
  final String customerAddress;

  final int totalItems;
  final double totalGrossWeight;
  final double totalNetWeight;

  final double subtotal;
  final double makingChargesTotal;
  final double discount;
  final double taxableAmount;
  final double cgst;
  final double sgst;
  final double igst;
  final double grandTotal;
  final double paidAmount;
  final double balanceAmount;

  final String paymentStatus; // 'Paid', 'Partial', 'Pending'
  final String paymentMode; // 'Cash', 'UPI', 'Card', 'Bank Transfer'
  final String paymentReference;

  final String notes;
  final String termsAndConditions;
  final List<InvoiceItemModel> items;

  InvoiceModel({
    required this.id,
    required this.invoiceNumber,
    required this.invoiceDate,
    this.invoiceStatus = 'Confirmed',
    required this.customerId,
    required this.customerName,
    required this.customerMobile,
    this.customerAddress = '',
    required this.totalItems,
    required this.totalGrossWeight,
    required this.totalNetWeight,
    required this.subtotal,
    this.makingChargesTotal = 0.0,
    this.discount = 0.0,
    required this.taxableAmount,
    this.cgst = 0.0,
    this.sgst = 0.0,
    this.igst = 0.0,
    required this.grandTotal,
    required this.paidAmount,
    required this.balanceAmount,
    this.paymentStatus = 'Paid',
    this.paymentMode = 'Cash',
    this.paymentReference = '',
    this.notes = '',
    this.termsAndConditions = '1. Jewellery sold is verified for purity.\n2. Returns strictly with original invoice within 7 days.',
    this.items = const [],
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    var itemList = <InvoiceItemModel>[];
    if (json['items'] is List) {
      itemList = (json['items'] as List)
          .map((i) => InvoiceItemModel.fromJson(i as Map<String, dynamic>))
          .toList();
    }

    final rawStatus = json['status']?.toString().toLowerCase() ?? json['invoice_status']?.toString().toLowerCase() ?? 'active';
    final invStatus = (rawStatus == 'cancelled') ? 'Cancelled' : 'Confirmed';

    final totalAmt = double.tryParse(json['total_amount']?.toString() ?? json['grand_total']?.toString() ?? '0') ?? 0.0;
    final paidAmt = double.tryParse(json['paid_amount']?.toString() ?? '0') ?? 0.0;
    final balAmt = double.tryParse(json['balance_amount']?.toString() ?? '0') ?? (totalAmt - paidAmt);

    String payStatus = json['payment_status']?.toString() ?? '';
    if (payStatus.isEmpty) {
      if (balAmt <= 0) {
        payStatus = 'Paid';
      } else if (paidAmt > 0) {
        payStatus = 'Partial';
      } else {
        payStatus = 'Pending';
      }
    } else {
      final pLower = payStatus.toLowerCase();
      if (pLower == 'completed' || pLower == 'paid') payStatus = 'Paid';
      else if (pLower == 'partial') payStatus = 'Partial';
      else payStatus = 'Pending';
    }

    String payMode = json['payment_mode']?.toString() ?? 'Cash';
    if (payMode.isEmpty) payMode = 'Cash';
    else payMode = payMode.toUpperCase();

    return InvoiceModel(
      id: json['id']?.toString() ?? '',
      invoiceNumber: json['invoice_number']?.toString() ?? 'RJ-INV-1001',
      invoiceDate: json['invoice_date']?.toString() ?? json['created_at']?.toString() ?? '2026-11-25',
      invoiceStatus: invStatus,
      customerId: json['customer_id']?.toString() ?? '1',
      customerName: json['customer_name']?.toString() ?? json['name']?.toString() ?? 'General Customer',
      customerMobile: json['customer_phone']?.toString() ?? json['customer_mobile']?.toString() ?? '',
      customerAddress: json['customer_address']?.toString() ?? json['address']?.toString() ?? '',
      totalItems: (json['total_items'] as num?)?.toInt() ?? (itemList.isNotEmpty ? itemList.length : 1),
      totalGrossWeight: double.tryParse(json['total_gross_weight']?.toString() ?? '0') ?? 0.0,
      totalNetWeight: double.tryParse(json['total_net_weight']?.toString() ?? '0') ?? 0.0,
      subtotal: double.tryParse(json['subtotal']?.toString() ?? '0') ?? totalAmt,
      makingChargesTotal: double.tryParse(json['making_charges_total']?.toString() ?? '0') ?? 0.0,
      discount: double.tryParse(json['discount']?.toString() ?? '0') ?? 0.0,
      taxableAmount: double.tryParse(json['taxable_amount']?.toString() ?? '0') ?? totalAmt,
      cgst: double.tryParse(json['cgst']?.toString() ?? '0') ?? 0.0,
      sgst: double.tryParse(json['sgst']?.toString() ?? '0') ?? 0.0,
      igst: double.tryParse(json['igst']?.toString() ?? '0') ?? 0.0,
      grandTotal: totalAmt,
      paidAmount: paidAmt,
      balanceAmount: balAmt > 0 ? balAmt : 0.0,
      paymentStatus: payStatus,
      paymentMode: payMode,
      paymentReference: json['payment_reference']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      termsAndConditions: json['terms']?.toString() ?? '1. Jewellery sold is verified for purity.\n2. Returns strictly with original invoice within 7 days.',
      items: itemList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'invoice_number': invoiceNumber,
      'invoice_date': invoiceDate,
      'invoice_status': invoiceStatus,
      'customer_id': customerId,
      'customer_name': customerName,
      'customer_mobile': customerMobile,
      'customer_address': customerAddress,
      'total_items': totalItems,
      'total_gross_weight': totalGrossWeight,
      'total_net_weight': totalNetWeight,
      'subtotal': subtotal,
      'making_charges_total': makingChargesTotal,
      'discount': discount,
      'taxable_amount': taxableAmount,
      'cgst': cgst,
      'sgst': sgst,
      'igst': igst,
      'grand_total': grandTotal,
      'paid_amount': paidAmount,
      'balance_amount': balanceAmount,
      'payment_status': paymentStatus,
      'payment_mode': paymentMode,
      'payment_reference': paymentReference,
      'notes': notes,
      'terms': termsAndConditions,
      'items': items.map((i) => i.toJson()).toList(),
    };
  }
}
