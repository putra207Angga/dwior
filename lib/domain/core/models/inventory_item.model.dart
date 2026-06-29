class InventoryItem {
  final String id;
  final String name;
  final String? sku;
  final String category;
  final double stock;
  final String unit;
  final double threshold;
  final double costPrice;
  final double sellingPrice;
  final DateTime? lastRestocked;
  final String? industry; // cafe, showroom, retail, umkm
  final Map<String, dynamic>? metadata;

  InventoryItem({
    required this.id,
    required this.name,
    this.sku,
    required this.category,
    required this.stock,
    required this.unit,
    required this.threshold,
    this.costPrice = 0,
    this.sellingPrice = 0,
    this.lastRestocked,
    this.industry = 'retail',
    this.metadata = const {},
  });

  InventoryItem copyWith({
    String? id,
    String? name,
    String? sku,
    String? category,
    double? stock,
    String? unit,
    double? threshold,
    double? costPrice,
    double? sellingPrice,
    DateTime? lastRestocked,
    String? industry,
    Map<String, dynamic>? metadata,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      name: name ?? this.name,
      sku: sku ?? this.sku,
      category: category ?? this.category,
      stock: stock ?? this.stock,
      unit: unit ?? this.unit,
      threshold: threshold ?? this.threshold,
      costPrice: costPrice ?? this.costPrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      lastRestocked: lastRestocked ?? this.lastRestocked,
      industry: industry ?? this.industry,
      metadata: metadata ?? this.metadata,
    );
  }
}
