class InventoryItemModel {
  final String id;
  final String itemCode;
  final String barcode;
  final String itemName;
  final String metalType; // Gold / Silver
  final String category; // Rings, Chains, Necklaces, Bangles, Bracelets, Earrings, Pendants, Coins, Other
  final String description;
  final String purity; // 24K, 22K, 18K, 14K, 92.5 Silver
  final double grossWeight;
  final double stoneWeight;
  final double netWeight;
  final int openingQuantity;
  final int availableQuantity;
  final int minStockLevel;
  final double metalRate;
  final double makingCharges;
  final double wastage;
  final double purchaseCost;
  final double sellingPrice;
  final double valuation;
  final String stockStatus; // In Stock / Low Stock / Out of Stock
  final String stockLocation; // Tray 1, Locker A, Vault 2
  final String imagePath;
  final String dateAdded;

  String get status => stockStatus;

  InventoryItemModel({
    required this.id,
    required this.itemCode,
    this.barcode = '',
    required this.itemName,
    required this.metalType,
    required this.category,
    this.description = '',
    required this.purity,
    required this.grossWeight,
    this.stoneWeight = 0.0,
    required this.netWeight,
    this.openingQuantity = 1,
    required this.availableQuantity,
    this.minStockLevel = 2,
    required this.metalRate,
    this.makingCharges = 0.0,
    this.wastage = 0.0,
    required this.purchaseCost,
    required this.sellingPrice,
    required this.valuation,
    required this.stockStatus,
    this.stockLocation = 'Main Vault Tray A-1',
    this.imagePath = '',
    this.dateAdded = '23 Nov 2026',
  });

  factory InventoryItemModel.fromJson(Map<String, dynamic> json) {
    return InventoryItemModel(
      id: json['id']?.toString() ?? '',
      itemCode: json['item_code']?.toString() ?? '',
      barcode: json['barcode']?.toString() ?? '',
      itemName: json['item_name']?.toString() ?? '',
      metalType: json['metal_type']?.toString() ?? 'Gold',
      category: json['category']?.toString() ?? 'Rings',
      description: json['description']?.toString() ?? '',
      purity: json['purity']?.toString() ?? '22K',
      grossWeight: double.tryParse(json['gross_weight']?.toString() ?? '0') ?? 0.0,
      stoneWeight: double.tryParse(json['stone_weight']?.toString() ?? '0') ?? 0.0,
      netWeight: double.tryParse(json['net_weight']?.toString() ?? '0') ?? 0.0,
      openingQuantity: int.tryParse(json['quantity']?.toString() ?? json['opening_quantity']?.toString() ?? '1') ?? 1,
      availableQuantity: int.tryParse(json['available_stock']?.toString() ?? json['available_quantity']?.toString() ?? '0') ?? 0,
      minStockLevel: int.tryParse(json['min_stock']?.toString() ?? json['min_stock_level']?.toString() ?? '2') ?? 2,
      metalRate: double.tryParse(json['rate']?.toString() ?? json['metal_rate']?.toString() ?? '0') ?? 0.0,
      makingCharges: double.tryParse(json['making_charge_per_gram']?.toString() ?? json['making_charges']?.toString() ?? '0') ?? 0.0,
      wastage: double.tryParse(json['wastage_pct']?.toString() ?? json['wastage']?.toString() ?? '0') ?? 0.0,
      purchaseCost: double.tryParse(json['purchase_cost']?.toString() ?? '0') ?? 0.0,
      sellingPrice: double.tryParse(json['selling_price']?.toString() ?? '0') ?? 0.0,
      valuation: double.tryParse(json['valuation']?.toString() ?? '0') ?? 0.0,
      stockStatus: json['status']?.toString() ?? json['stock_status']?.toString() ?? 'in_stock',
      stockLocation: json['stock_location']?.toString() ?? 'Main Vault Tray A-1',
      imagePath: json['image_url']?.toString() ?? json['image_path']?.toString() ?? '',
      dateAdded: json['created_at']?.toString() ?? json['date_added']?.toString() ?? '23 Nov 2026',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'item_code': itemCode,
      'barcode': barcode,
      'item_name': itemName,
      'metal_type': metalType,
      'category': category,
      'description': description,
      'purity': purity,
      'gross_weight': grossWeight,
      'stone_weight': stoneWeight,
      'net_weight': netWeight,
      'opening_quantity': openingQuantity,
      'available_quantity': availableQuantity,
      'min_stock_level': minStockLevel,
      'metal_rate': metalRate,
      'making_charges': makingCharges,
      'wastage': wastage,
      'purchase_cost': purchaseCost,
      'selling_price': sellingPrice,
      'valuation': valuation,
      'stock_status': stockStatus,
      'stock_location': stockLocation,
      'image_path': imagePath,
      'date_added': dateAdded,
    };
  }
}
