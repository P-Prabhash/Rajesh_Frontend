class StockMovementModel {
  final String id;
  final String date;
  final String itemCode;
  final String itemName;
  final String metalType;
  final String movementType; // Purchase Inward / Sales Outward / Sales Return / Purchase Return / Stock Adjustment
  final int quantity;
  final double weightGrams;
  final String referenceNumber;
  final String createdBy;

  StockMovementModel({
    required this.id,
    required this.date,
    required this.itemCode,
    required this.itemName,
    required this.metalType,
    required this.movementType,
    required this.quantity,
    required this.weightGrams,
    this.referenceNumber = '',
    this.createdBy = 'Administrator',
  });

  factory StockMovementModel.fromJson(Map<String, dynamic> json) {
    return StockMovementModel(
      id: json['id']?.toString() ?? '',
      date: json['date']?.toString() ?? '',
      itemCode: json['item_code']?.toString() ?? '',
      itemName: json['item_name']?.toString() ?? '',
      metalType: json['metal_type']?.toString() ?? 'Gold',
      movementType: json['movement_type']?.toString() ?? 'Purchase Inward',
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      weightGrams: (json['weight_grams'] as num?)?.toDouble() ?? 0.0,
      referenceNumber: json['reference_number']?.toString() ?? '',
      createdBy: json['created_by']?.toString() ?? 'Administrator',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date,
      'item_code': itemCode,
      'item_name': itemName,
      'metal_type': metalType,
      'movement_type': movementType,
      'quantity': quantity,
      'weight_grams': weightGrams,
      'reference_number': referenceNumber,
      'created_by': createdBy,
    };
  }
}
