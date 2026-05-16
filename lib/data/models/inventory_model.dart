// lib/data/models/inventory_model.dart
class InventoryModel {
  final String id;
  final String businessId;
  final String partName;
  final String partCode;
  final String category;
  final int quantity;
  final int minimumStock;
  final double costPrice;
  final double sellingPrice;
  final String? supplier;
  final String? location;
  final String? description;
  final DateTime? lastRestockDate;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  InventoryModel({
    required this.id,
    required this.businessId,
    required this.partName,
    required this.partCode,
    required this.category,
    required this.quantity,
    required this.minimumStock,
    required this.costPrice,
    required this.sellingPrice,
    this.supplier,
    this.location,
    this.description,
    this.lastRestockDate,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });

  factory InventoryModel.fromJson(Map<String, dynamic> json) {
    return InventoryModel(
      id: json['_id'] ?? '',
      businessId: json['businessId'] ?? '',
      partName: json['partName'] ?? '',
      partCode: json['partCode'] ?? '',
      category: json['category'] ?? '',
      quantity: json['quantity'] ?? 0,
      minimumStock: json['minimumStock'] ?? 0,
      costPrice: (json['costPrice'] ?? 0).toDouble(),
      sellingPrice: (json['sellingPrice'] ?? 0).toDouble(),
      supplier: json['supplier'],
      location: json['location'],
      description: json['description'],
      lastRestockDate: json['lastRestockDate'] != null 
        ? DateTime.parse(json['lastRestockDate']) 
        : null,
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'partName': partName,
      'partCode': partCode,
      'category': category,
      'quantity': quantity,
      'minimumStock': minimumStock,
      'costPrice': costPrice,
      'sellingPrice': sellingPrice,
      'supplier': supplier,
      'location': location,
      'description': description,
    };
  }

  bool get isLowStock => quantity <= minimumStock;

  double get profit => sellingPrice - costPrice;

  double get profitMargin => ((sellingPrice - costPrice) / sellingPrice * 100);

  InventoryModel copyWith({
    String? id,
    String? businessId,
    String? partName,
    String? partCode,
    String? category,
    int? quantity,
    int? minimumStock,
    double? costPrice,
    double? sellingPrice,
    String? supplier,
    String? location,
    String? description,
    DateTime? lastRestockDate,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InventoryModel(
      id: id ?? this.id,
      businessId: businessId ?? this.businessId,
      partName: partName ?? this.partName,
      partCode: partCode ?? this.partCode,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      minimumStock: minimumStock ?? this.minimumStock,
      costPrice: costPrice ?? this.costPrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      supplier: supplier ?? this.supplier,
      location: location ?? this.location,
      description: description ?? this.description,
      lastRestockDate: lastRestockDate ?? this.lastRestockDate,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
