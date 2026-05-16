// lib/data/models/repair_model.dart
class PartModel {
  final String partId;
  final String partName;
  final int quantity;
  final double costPrice;
  final double sellingPrice;
  final double subtotal;

  PartModel({
    required this.partId,
    required this.partName,
    required this.quantity,
    required this.costPrice,
    required this.sellingPrice,
    required this.subtotal,
  });

  factory PartModel.fromJson(Map<String, dynamic> json) {
    return PartModel(
      partId: json['partId'] ?? '',
      partName: json['partName'] ?? '',
      quantity: json['quantity'] ?? 0,
      costPrice: (json['costPrice'] ?? 0).toDouble(),
      sellingPrice: (json['sellingPrice'] ?? 0).toDouble(),
      subtotal: (json['subtotal'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'partId': partId,
      'partName': partName,
      'quantity': quantity,
      'costPrice': costPrice,
      'sellingPrice': sellingPrice,
      'subtotal': subtotal,
    };
  }
}

class RepairModel {
  final String id;
  final String repairNumber;
  final String customerId;
  final String deviceType;
  final String? deviceBrand;
  final String? deviceModel;
  final String? deviceImei;
  final String? serialNumber;
  final String issueDescription;
  final String status;
  final String priority;
  final double? estimatedCost;
  final double actualCost;
  final List<PartModel> partsUsed;
  final double laborCost;
  final String? assignedTechnician;
  final String? technicianNotes;
  final String? customerNotes;
  final DateTime? startDate;
  final DateTime? completionDate;
  final int? warrantyPeriod;
  final DateTime? warrantyExpiry;
  final List<String> attachments;
  final DateTime createdAt;
  final DateTime updatedAt;

  RepairModel({
    required this.id,
    required this.repairNumber,
    required this.customerId,
    required this.deviceType,
    this.deviceBrand,
    this.deviceModel,
    this.deviceImei,
    this.serialNumber,
    required this.issueDescription,
    required this.status,
    required this.priority,
    this.estimatedCost,
    this.actualCost = 0.0,
    this.partsUsed = const [],
    this.laborCost = 0.0,
    this.assignedTechnician,
    this.technicianNotes,
    this.customerNotes,
    this.startDate,
    this.completionDate,
    this.warrantyPeriod,
    this.warrantyExpiry,
    this.attachments = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  factory RepairModel.fromJson(Map<String, dynamic> json) {
    return RepairModel(
      id: json['_id'] ?? '',
      repairNumber: json['repairNumber'] ?? '',
      customerId: json['customerId'] ?? '',
      deviceType: json['deviceType'] ?? '',
      deviceBrand: json['deviceBrand'],
      deviceModel: json['deviceModel'],
      deviceImei: json['deviceImei'],
      serialNumber: json['serialNumber'],
      issueDescription: json['issueDescription'] ?? '',
      status: json['status'] ?? 'pending',
      priority: json['priority'] ?? 'medium',
      estimatedCost: json['estimatedCost']?.toDouble(),
      actualCost: (json['actualCost'] ?? 0).toDouble(),
      partsUsed: List<PartModel>.from(
        (json['partsUsed'] ?? []).map((x) => PartModel.fromJson(x))
      ),
      laborCost: (json['laborCost'] ?? 0).toDouble(),
      assignedTechnician: json['assignedTechnician'],
      technicianNotes: json['technicianNotes'],
      customerNotes: json['customerNotes'],
      startDate: json['startDate'] != null ? DateTime.parse(json['startDate']) : null,
      completionDate: json['completionDate'] != null ? DateTime.parse(json['completionDate']) : null,
      warrantyPeriod: json['warrantyPeriod'],
      warrantyExpiry: json['warrantyExpiry'] != null ? DateTime.parse(json['warrantyExpiry']) : null,
      attachments: List<String>.from(json['attachments'] ?? []),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'deviceType': deviceType,
      'deviceBrand': deviceBrand,
      'deviceModel': deviceModel,
      'deviceImei': deviceImei,
      'serialNumber': serialNumber,
      'issueDescription': issueDescription,
      'status': status,
      'priority': priority,
      'estimatedCost': estimatedCost,
      'partsUsed': partsUsed.map((x) => x.toJson()).toList(),
      'laborCost': laborCost,
      'technicianNotes': technicianNotes,
      'customerNotes': customerNotes,
    };
  }

  double get totalCost {
    return actualCost + laborCost;
  }

  RepairModel copyWith({
    String? id,
    String? repairNumber,
    String? customerId,
    String? deviceType,
    String? deviceBrand,
    String? deviceModel,
    String? deviceImei,
    String? serialNumber,
    String? issueDescription,
    String? status,
    String? priority,
    double? estimatedCost,
    double? actualCost,
    List<PartModel>? partsUsed,
    double? laborCost,
    String? assignedTechnician,
    String? technicianNotes,
    String? customerNotes,
    DateTime? startDate,
    DateTime? completionDate,
    int? warrantyPeriod,
    DateTime? warrantyExpiry,
    List<String>? attachments,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return RepairModel(
      id: id ?? this.id,
      repairNumber: repairNumber ?? this.repairNumber,
      customerId: customerId ?? this.customerId,
      deviceType: deviceType ?? this.deviceType,
      deviceBrand: deviceBrand ?? this.deviceBrand,
      deviceModel: deviceModel ?? this.deviceModel,
      deviceImei: deviceImei ?? this.deviceImei,
      serialNumber: serialNumber ?? this.serialNumber,
      issueDescription: issueDescription ?? this.issueDescription,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      estimatedCost: estimatedCost ?? this.estimatedCost,
      actualCost: actualCost ?? this.actualCost,
      partsUsed: partsUsed ?? this.partsUsed,
      laborCost: laborCost ?? this.laborCost,
      assignedTechnician: assignedTechnician ?? this.assignedTechnician,
      technicianNotes: technicianNotes ?? this.technicianNotes,
      customerNotes: customerNotes ?? this.customerNotes,
      startDate: startDate ?? this.startDate,
      completionDate: completionDate ?? this.completionDate,
      warrantyPeriod: warrantyPeriod ?? this.warrantyPeriod,
      warrantyExpiry: warrantyExpiry ?? this.warrantyExpiry,
      attachments: attachments ?? this.attachments,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
