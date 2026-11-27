import 'purchase_item_model.dart';

class PurchaseModel {
  final String id;
  final String purchaseNumber;
  final String purchaseDate;
  final String supplierName;
  final String supplierMobile;
  final String supplierAddress;
  final String supplierGst;
  final String purchaseType; // Gold Purchase / Silver Purchase
  final String metalType; // Gold / Silver
  final String referenceNumber;
  final String supplierInvoiceNumber;
  final List<PurchaseItemModel> items;
  final double totalGrossWeight;
  final double totalNetWeight;
  final double subtotal;
  final double makingChargesTotal;
  final double otherChargesTotal;
  final double discount;
  final double gstAmount;
  final double grandTotal;
  final double paidAmount;
  final double balanceAmount;
  final String paymentStatus; // Paid / Partial / Pending
  final String paymentMode; // Cash / UPI / Card / Bank Transfer
  final String notes;

  PurchaseModel({
    required this.id,
    required this.purchaseNumber,
    required this.purchaseDate,
    required this.supplierName,
    required this.supplierMobile,
    this.supplierAddress = '',
    this.supplierGst = '',
    required this.purchaseType,
    required this.metalType,
    this.referenceNumber = '',
    this.supplierInvoiceNumber = '',
    required this.items,
    required this.totalGrossWeight,
    required this.totalNetWeight,
    required this.subtotal,
    this.makingChargesTotal = 0.0,
    this.otherChargesTotal = 0.0,
    this.discount = 0.0,
    this.gstAmount = 0.0,
    required this.grandTotal,
    required this.paidAmount,
    required this.balanceAmount,
    required this.paymentStatus,
    required this.paymentMode,
    this.notes = '',
  });

  factory PurchaseModel.fromJson(Map<String, dynamic> json) {
    var rawItems = json['items'];
    List<PurchaseItemModel> parsedItems = [];
    if (rawItems is List) {
      parsedItems = rawItems.map((i) => PurchaseItemModel.fromJson(i as Map<String, dynamic>)).toList();
    }

    if (parsedItems.isEmpty && json['item_name'] != null) {
      parsedItems = [
        PurchaseItemModel(
          id: '1',
          metalType: json['metal_type']?.toString() ?? 'Gold',
          itemName: json['item_name']?.toString() ?? 'Jewellery Item',
          grossWeight: double.tryParse(json['gross_weight']?.toString() ?? '0') ?? 0.0,
          netWeight: double.tryParse(json['net_weight']?.toString() ?? '0') ?? 0.0,
          ratePerGram: double.tryParse(json['rate']?.toString() ?? '0') ?? 0.0,
          makingCharges: double.tryParse(json['charges']?.toString() ?? '0') ?? 0.0,
          purity: json['purity']?.toString() ?? '22K',
          itemTotal: double.tryParse(json['total_amount']?.toString() ?? '0') ?? 0.0,
        )
      ];
    }

    String statusStr = json['payment_status']?.toString() ?? 'Paid';
    if (statusStr.toLowerCase() == 'completed') {
      statusStr = 'Paid';
    } else if (statusStr.isNotEmpty) {
      statusStr = statusStr[0].toUpperCase() + statusStr.substring(1).toLowerCase();
    }

    String typeStr = json['purchase_type']?.toString() ?? 'Gold Purchase';
    if (typeStr.toLowerCase() == 'finished_goods' || typeStr.toLowerCase() == 'raw_gold') {
      typeStr = 'Gold Purchase';
    } else if (typeStr.isNotEmpty) {
      typeStr = typeStr.replaceAll('_', ' ');
      typeStr = typeStr[0].toUpperCase() + typeStr.substring(1);
    }

    String modeStr = json['payment_mode']?.toString() ?? 'Cash';
    if (modeStr.isNotEmpty) {
      modeStr = modeStr.toUpperCase() == 'UPI' ? 'UPI' : (modeStr[0].toUpperCase() + modeStr.substring(1).toLowerCase());
    }

    return PurchaseModel(
      id: json['id']?.toString() ?? '',
      purchaseNumber: json['purchase_number']?.toString() ?? '',
      purchaseDate: json['purchase_date']?.toString() ?? '',
      supplierName: json['supplier_name']?.toString() ?? 'General Supplier',
      supplierMobile: json['supplier_phone']?.toString() ?? json['supplier_mobile']?.toString() ?? '',
      supplierAddress: json['supplier_address']?.toString() ?? '',
      supplierGst: json['supplier_gstin']?.toString() ?? json['supplier_gst']?.toString() ?? '',
      purchaseType: typeStr,
      metalType: json['metal_type']?.toString() ?? 'Gold',
      referenceNumber: json['reference_number']?.toString() ?? '',
      supplierInvoiceNumber: json['supplier_invoice_ref']?.toString() ?? json['supplier_invoice_number']?.toString() ?? '',
      items: parsedItems,
      totalGrossWeight: double.tryParse(json['gross_weight']?.toString() ?? json['total_gross_weight']?.toString() ?? '0') ?? 0.0,
      totalNetWeight: double.tryParse(json['net_weight']?.toString() ?? json['total_net_weight']?.toString() ?? '0') ?? 0.0,
      subtotal: double.tryParse(json['subtotal']?.toString() ?? '0') ?? 0.0,
      makingChargesTotal: double.tryParse(json['making_charges_total']?.toString() ?? '0') ?? 0.0,
      otherChargesTotal: double.tryParse(json['charges']?.toString() ?? json['other_charges_total']?.toString() ?? '0') ?? 0.0,
      discount: double.tryParse(json['discount_amount']?.toString() ?? json['discount']?.toString() ?? '0') ?? 0.0,
      gstAmount: double.tryParse(json['tax_amount']?.toString() ?? json['gst_amount']?.toString() ?? '0') ?? 0.0,
      grandTotal: double.tryParse(json['total_amount']?.toString() ?? json['grand_total']?.toString() ?? '0') ?? 0.0,
      paidAmount: double.tryParse(json['paid_amount']?.toString() ?? '0') ?? 0.0,
      balanceAmount: double.tryParse(json['balance_amount']?.toString() ?? '0') ?? 0.0,
      paymentStatus: statusStr,
      paymentMode: modeStr,
      notes: json['notes']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'purchase_number': purchaseNumber,
      'purchase_date': purchaseDate,
      'supplier_name': supplierName,
      'supplier_mobile': supplierMobile,
      'supplier_address': supplierAddress,
      'supplier_gst': supplierGst,
      'purchase_type': purchaseType,
      'metal_type': metalType,
      'reference_number': referenceNumber,
      'supplier_invoice_number': supplierInvoiceNumber,
      'items': items.map((i) => i.toJson()).toList(),
      'total_gross_weight': totalGrossWeight,
      'total_net_weight': totalNetWeight,
      'subtotal': subtotal,
      'making_charges_total': makingChargesTotal,
      'other_charges_total': otherChargesTotal,
      'discount': discount,
      'gst_amount': gstAmount,
      'grand_total': grandTotal,
      'paid_amount': paidAmount,
      'balance_amount': balanceAmount,
      'payment_status': paymentStatus,
      'payment_mode': paymentMode,
      'notes': notes,
    };
  }
}
