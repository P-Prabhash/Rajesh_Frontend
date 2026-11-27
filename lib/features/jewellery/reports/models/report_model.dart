import 'package:flutter/material.dart';

class ReportSummaryModel {
  final double totalSales;
  final double totalPurchases;
  final double totalPaymentsReceived;
  final double totalOutstandingAmount;
  final double totalProfit;
  final int totalTransactions;

  ReportSummaryModel({
    this.totalSales = 0.0,
    this.totalPurchases = 0.0,
    this.totalPaymentsReceived = 0.0,
    this.totalOutstandingAmount = 0.0,
    this.totalProfit = 0.0,
    this.totalTransactions = 0,
  });

  factory ReportSummaryModel.fromJson(Map<String, dynamic> json) {
    if (json.containsKey('sales') && json.containsKey('purchases')) {
      final salesMap = json['sales'] as Map<String, dynamic>? ?? {};
      final purchMap = json['purchases'] as Map<String, dynamic>? ?? {};
      final payMap = json['payments'] as Map<String, dynamic>? ?? {};

      final salesAmt = double.tryParse(salesMap['total_sales_amount']?.toString() ?? '0') ?? 0.0;
      final purchAmt = double.tryParse(purchMap['total_purchase_expenditure']?.toString() ?? '0') ?? 0.0;
      final receipts = double.tryParse(payMap['total_customer_receipts']?.toString() ?? '0') ?? 0.0;
      final pending = double.tryParse(salesMap['total_pending_amount']?.toString() ?? '0') ?? 0.0;
      final estProfit = salesAmt > purchAmt ? (salesAmt - purchAmt) : (salesAmt * 0.15);
      final count = (salesMap['total_sales_count'] as num?)?.toInt() ?? 0;

      return ReportSummaryModel(
        totalSales: salesAmt,
        totalPurchases: purchAmt,
        totalPaymentsReceived: receipts,
        totalOutstandingAmount: pending,
        totalProfit: estProfit > 0 ? estProfit : 0.0,
        totalTransactions: count,
      );
    }

    return ReportSummaryModel(
      totalSales: double.tryParse(json['total_sales']?.toString() ?? '0') ?? 0.0,
      totalPurchases: double.tryParse(json['total_purchases']?.toString() ?? '0') ?? 0.0,
      totalPaymentsReceived: double.tryParse(json['total_payments_received']?.toString() ?? '0') ?? 0.0,
      totalOutstandingAmount: double.tryParse(json['total_outstanding_amount']?.toString() ?? '0') ?? 0.0,
      totalProfit: double.tryParse(json['total_profit']?.toString() ?? '0') ?? 0.0,
      totalTransactions: (json['total_transactions'] as num?)?.toInt() ?? 0,
    );
  }
}

class ReportItemModel {
  final String id;
  final String date;
  final String code;
  final String title;
  final String category;
  final String type;
  final String partyName;
  final String metalType;
  final double weightGrams;
  final double subtotal;
  final double tax;
  final double totalAmount;
  final String paymentStatus;

  ReportItemModel({
    required this.id,
    required this.date,
    required this.code,
    required this.title,
    required this.category,
    required this.type,
    required this.partyName,
    this.metalType = 'Gold',
    this.weightGrams = 0.0,
    this.subtotal = 0.0,
    this.tax = 0.0,
    required this.totalAmount,
    this.paymentStatus = 'Completed',
  });

  factory ReportItemModel.fromJson(Map<String, dynamic> json) {
    final rawDate = json['sale_date']?.toString() ??
        json['purchase_date']?.toString() ??
        json['invoice_date']?.toString() ??
        json['date']?.toString() ??
        json['created_at']?.toString() ??
        '2026-11-25';

    final rawCode = json['invoice_number']?.toString() ??
        json['purchase_number']?.toString() ??
        json['item_code']?.toString() ??
        json['customer_code']?.toString() ??
        json['supplier_code']?.toString() ??
        json['code']?.toString() ??
        'RJ-RPT-100';

    final rawTitle = json['item_name']?.toString() ??
        json['title']?.toString() ??
        json['name']?.toString() ??
        'Report Entry';

    final rawParty = json['customer_name']?.toString() ??
        json['supplier_name']?.toString() ??
        json['party_name']?.toString() ??
        json['name']?.toString() ??
        'General';

    final weight = double.tryParse(json['net_weight']?.toString() ??
            json['gross_weight']?.toString() ??
            json['weight_gms']?.toString() ??
            json['weight']?.toString() ??
            '0') ??
        0.0;

    final total = double.tryParse(json['total_amount']?.toString() ??
            json['total_purchased']?.toString() ??
            json['total_expenditure']?.toString() ??
            json['selling_price']?.toString() ??
            json['purchase_cost']?.toString() ??
            json['grand_total']?.toString() ??
            '0') ??
        0.0;

    final sub = double.tryParse(json['subtotal']?.toString() ?? '0') ?? total;
    final taxAmt = double.tryParse(json['tax_amount']?.toString() ?? '0') ?? 0.0;

    String status = json['payment_status']?.toString() ??
        json['status']?.toString() ??
        'Completed';
    if (status.toLowerCase() == 'paid' || status.toLowerCase() == 'completed' || status.toLowerCase() == 'active') {
      status = 'Completed';
    } else if (status.toLowerCase() == 'partial') {
      status = 'Partial';
    } else if (status.toLowerCase() == 'pending') {
      status = 'Pending';
    }

    return ReportItemModel(
      id: json['id']?.toString() ?? '',
      date: rawDate,
      code: rawCode,
      title: rawTitle,
      category: json['category']?.toString() ?? json['sales_type']?.toString() ?? json['purchase_type']?.toString() ?? 'General',
      type: json['sales_type']?.toString() ?? json['purchase_type']?.toString() ?? json['type']?.toString() ?? 'Transaction',
      partyName: rawParty,
      metalType: (json['metal_type']?.toString() ?? 'Gold').toUpperCase(),
      weightGrams: weight,
      subtotal: sub,
      tax: taxAmt,
      totalAmount: total,
      paymentStatus: status,
    );
  }
}

class ReportCategoryGroup {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final List<String> reports;

  const ReportCategoryGroup({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.reports,
  });
}
