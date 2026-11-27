class InventorySummaryModel {
  final int totalItemsCount;
  final double totalGoldStockWeightGrams;
  final double totalSilverStockWeightGrams;
  final double totalStockValuationAmount;

  InventorySummaryModel({
    required this.totalItemsCount,
    required this.totalGoldStockWeightGrams,
    required this.totalSilverStockWeightGrams,
    required this.totalStockValuationAmount,
  });

  factory InventorySummaryModel.fromJson(Map<String, dynamic> json) {
    return InventorySummaryModel(
      totalItemsCount: (json['total_items_count'] as num?)?.toInt() ?? 0,
      totalGoldStockWeightGrams: (json['total_gold_stock_grams'] as num?)?.toDouble() ?? 0.0,
      totalSilverStockWeightGrams: (json['total_silver_stock_grams'] as num?)?.toDouble() ?? 0.0,
      totalStockValuationAmount: (json['total_stock_valuation'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_items_count': totalItemsCount,
      'total_gold_stock_grams': totalGoldStockWeightGrams,
      'total_silver_stock_grams': totalSilverStockWeightGrams,
      'total_stock_valuation': totalStockValuationAmount,
    };
  }
}
