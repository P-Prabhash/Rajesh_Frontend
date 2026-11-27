class PurchaseItemModel {
  final String id;
  final String metalType; // Gold / Silver
  final String itemName;
  final String category;
  final String purity; // 22K, 24K, 18K, 92.5 Silver
  final double grossWeight;
  final double stoneWeight;
  final double netWeight;
  final int quantity;
  final double ratePerGram;
  final double makingCharges;
  final double otherCharges;
  final double itemTotal;

  PurchaseItemModel({
    required this.id,
    required this.metalType,
    required this.itemName,
    this.category = 'Jewellery Stock',
    this.purity = '22K',
    required this.grossWeight,
    this.stoneWeight = 0.0,
    required this.netWeight,
    this.quantity = 1,
    required this.ratePerGram,
    this.makingCharges = 0.0,
    this.otherCharges = 0.0,
    required this.itemTotal,
  });

  factory PurchaseItemModel.fromJson(Map<String, dynamic> json) {
    return PurchaseItemModel(
      id: json['id']?.toString() ?? '',
      metalType: json['metal_type']?.toString() ?? 'Gold',
      itemName: json['item_name']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Jewellery Stock',
      purity: json['purity']?.toString() ?? '22K',
      grossWeight: double.tryParse(json['gross_weight']?.toString() ?? '0') ?? 0.0,
      stoneWeight: double.tryParse(json['stone_weight']?.toString() ?? '0') ?? 0.0,
      netWeight: double.tryParse(json['net_weight']?.toString() ?? '0') ?? 0.0,
      quantity: int.tryParse(json['quantity']?.toString() ?? '1') ?? 1,
      ratePerGram: double.tryParse(json['rate']?.toString() ?? json['rate_per_gram']?.toString() ?? '0') ?? 0.0,
      makingCharges: double.tryParse(json['making_charges']?.toString() ?? '0') ?? 0.0,
      otherCharges: double.tryParse(json['charges']?.toString() ?? json['other_charges']?.toString() ?? '0') ?? 0.0,
      itemTotal: double.tryParse(json['total_price']?.toString() ?? json['item_total']?.toString() ?? '0') ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'metal_type': metalType,
      'item_name': itemName,
      'category': category,
      'purity': purity,
      'gross_weight': grossWeight,
      'stone_weight': stoneWeight,
      'net_weight': netWeight,
      'quantity': quantity,
      'rate_per_gram': ratePerGram,
      'making_charges': makingCharges,
      'other_charges': otherCharges,
      'item_total': itemTotal,
    };
  }
}
