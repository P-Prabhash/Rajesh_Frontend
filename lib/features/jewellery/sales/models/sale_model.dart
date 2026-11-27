class SaleItemModel {
  final String id;
  final String category; // Gold / Silver
  final String name;
  final String description;
  final String purity; // 22K, 24K, 18K, 92.5 Silver
  final double grossWeight;
  final double stoneWeight;
  final double netWeight;
  final double ratePerGram;
  final double makingCharges;
  final double wastage;
  final int quantity;
  final double amount;

  SaleItemModel({
    required this.id,
    required this.category,
    required this.name,
    this.description = '',
    this.purity = '22K',
    required this.grossWeight,
    this.stoneWeight = 0.0,
    required this.netWeight,
    required this.ratePerGram,
    this.makingCharges = 0.0,
    this.wastage = 0.0,
    this.quantity = 1,
    required this.amount,
  });

  factory SaleItemModel.fromJson(Map<String, dynamic> json) {
    return SaleItemModel(
      id: json['id']?.toString() ?? '',
      category: json['metal_type']?.toString() ?? json['category']?.toString() ?? 'Gold',
      name: json['item_name']?.toString() ?? json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      purity: json['purity']?.toString() ?? '22K',
      grossWeight: double.tryParse(json['gross_weight']?.toString() ?? '0') ?? 0.0,
      stoneWeight: double.tryParse(json['stone_weight']?.toString() ?? '0') ?? 0.0,
      netWeight: double.tryParse(json['net_weight']?.toString() ?? '0') ?? 0.0,
      ratePerGram: double.tryParse(json['rate']?.toString() ?? json['rate_per_gram']?.toString() ?? '0') ?? 0.0,
      makingCharges: double.tryParse(json['making_charge']?.toString() ?? json['making_charges']?.toString() ?? '0') ?? 0.0,
      wastage: double.tryParse(json['wastage']?.toString() ?? '0') ?? 0.0,
      quantity: int.tryParse(json['quantity']?.toString() ?? '1') ?? 1,
      amount: double.tryParse(json['total_price']?.toString() ?? json['amount']?.toString() ?? '0') ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'name': name,
      'description': description,
      'purity': purity,
      'gross_weight': grossWeight,
      'stone_weight': stoneWeight,
      'net_weight': netWeight,
      'rate_per_gram': ratePerGram,
      'making_charges': makingCharges,
      'wastage': wastage,
      'quantity': quantity,
      'amount': amount,
    };
  }
}

class SaleModel {
  final String id;
  final String invoiceNumber;
  final String date;
  final String customerName;
  final String customerMobile;
  final String customerAddress;
  final String customerGst;
  final String salesType; // Gold Sale / Silver Sale
  final List<SaleItemModel> items;
  final double grossWeight;
  final double netWeight;
  final double subtotal;
  final double makingChargesTotal;
  final double wastageTotal;
  final double discount;
  final double gstAmount;
  final double grandTotal;
  final double paidAmount;
  final double balanceAmount;
  final String paymentStatus; // Paid / Partial / Pending
  final String paymentMode; // Cash / UPI / Card / Bank Transfer

  SaleModel({
    required this.id,
    required this.invoiceNumber,
    required this.date,
    required this.customerName,
    required this.customerMobile,
    this.customerAddress = '',
    this.customerGst = '',
    required this.salesType,
    required this.items,
    required this.grossWeight,
    required this.netWeight,
    required this.subtotal,
    this.makingChargesTotal = 0.0,
    this.wastageTotal = 0.0,
    this.discount = 0.0,
    this.gstAmount = 0.0,
    required this.grandTotal,
    required this.paidAmount,
    required this.balanceAmount,
    required this.paymentStatus,
    required this.paymentMode,
  });

  factory SaleModel.fromJson(Map<String, dynamic> json) {
    var rawItems = json['items'];
    List<SaleItemModel> parsedItems = [];
    if (rawItems is List) {
      parsedItems = rawItems.map((i) => SaleItemModel.fromJson(i as Map<String, dynamic>)).toList();
    }

    if (parsedItems.isEmpty && json['item_name'] != null) {
      parsedItems = [
        SaleItemModel(
          id: '1',
          category: json['metal_type']?.toString() ?? 'Gold',
          name: json['item_name']?.toString() ?? 'Jewellery Item',
          grossWeight: double.tryParse(json['gross_weight']?.toString() ?? '0') ?? 0.0,
          netWeight: double.tryParse(json['net_weight']?.toString() ?? '0') ?? 0.0,
          ratePerGram: double.tryParse(json['rate']?.toString() ?? '0') ?? 0.0,
          makingCharges: double.tryParse(json['making_charges']?.toString() ?? '0') ?? 0.0,
          purity: json['purity']?.toString() ?? '22K',
          amount: double.tryParse(json['total_amount']?.toString() ?? '0') ?? 0.0,
        )
      ];
    }

    String statusStr = json['payment_status']?.toString() ?? 'Paid';
    if (statusStr.toLowerCase() == 'completed') {
      statusStr = 'Paid';
    } else if (statusStr.isNotEmpty) {
      statusStr = statusStr[0].toUpperCase() + statusStr.substring(1).toLowerCase();
    }

    String typeStr = json['sales_type']?.toString() ?? 'Gold Sale';
    if (typeStr.toLowerCase() == 'retail' || typeStr.toLowerCase() == 'wholesale') {
      typeStr = 'Gold Sale';
    } else if (typeStr.isNotEmpty) {
      typeStr = typeStr.replaceAll('_', ' ');
      typeStr = typeStr[0].toUpperCase() + typeStr.substring(1);
    }

    String modeStr = json['payment_mode']?.toString() ?? 'Cash';
    if (modeStr.isNotEmpty) {
      modeStr = modeStr.toUpperCase() == 'UPI' ? 'UPI' : (modeStr[0].toUpperCase() + modeStr.substring(1).toLowerCase());
    }

    return SaleModel(
      id: json['id']?.toString() ?? '',
      invoiceNumber: json['invoice_number']?.toString() ?? '',
      date: json['sale_date']?.toString() ?? json['date']?.toString() ?? '',
      customerName: json['customer_name']?.toString() ?? 'Walk-in Customer',
      customerMobile: json['customer_phone']?.toString() ?? json['customer_mobile']?.toString() ?? '',
      customerAddress: json['customer_address']?.toString() ?? '',
      customerGst: json['customer_gstin']?.toString() ?? json['customer_gst']?.toString() ?? '',
      salesType: typeStr,
      items: parsedItems,
      grossWeight: double.tryParse(json['gross_weight']?.toString() ?? '0') ?? 0.0,
      netWeight: double.tryParse(json['net_weight']?.toString() ?? '0') ?? 0.0,
      subtotal: double.tryParse(json['subtotal']?.toString() ?? '0') ?? 0.0,
      makingChargesTotal: double.tryParse(json['making_charges']?.toString() ?? json['making_charges_total']?.toString() ?? '0') ?? 0.0,
      wastageTotal: double.tryParse(json['wastage_amount']?.toString() ?? json['wastage_total']?.toString() ?? '0') ?? 0.0,
      discount: double.tryParse(json['discount_amount']?.toString() ?? json['discount']?.toString() ?? '0') ?? 0.0,
      gstAmount: double.tryParse(json['tax_amount']?.toString() ?? json['gst_amount']?.toString() ?? '0') ?? 0.0,
      grandTotal: double.tryParse(json['total_amount']?.toString() ?? json['grand_total']?.toString() ?? '0') ?? 0.0,
      paidAmount: double.tryParse(json['paid_amount']?.toString() ?? '0') ?? 0.0,
      balanceAmount: double.tryParse(json['balance_amount']?.toString() ?? '0') ?? 0.0,
      paymentStatus: statusStr,
      paymentMode: modeStr,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'invoice_number': invoiceNumber,
      'date': date,
      'customer_name': customerName,
      'customer_mobile': customerMobile,
      'customer_address': customerAddress,
      'customer_gst': customerGst,
      'sales_type': salesType,
      'items': items.map((i) => i.toJson()).toList(),
      'gross_weight': grossWeight,
      'net_weight': netWeight,
      'subtotal': subtotal,
      'making_charges_total': makingChargesTotal,
      'wastage_total': wastageTotal,
      'discount': discount,
      'gst_amount': gstAmount,
      'grand_total': grandTotal,
      'paid_amount': paidAmount,
      'balance_amount': balanceAmount,
      'payment_status': paymentStatus,
      'payment_mode': paymentMode,
    };
  }
}
