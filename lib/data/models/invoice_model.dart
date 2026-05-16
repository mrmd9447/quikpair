// lib/data/models/invoice_model.dart
class InvoiceItemModel {
  final String repairId;
  final String description;
  final double amount;
  final double gstRate;
  final double gstAmount;
  final double total;

  InvoiceItemModel({
    required this.repairId,
    required this.description,
    required this.amount,
    this.gstRate = 18,
    required this.gstAmount,
    required this.total,
  });

  factory InvoiceItemModel.fromJson(Map<String, dynamic> json) {
    return InvoiceItemModel(
      repairId: json['repairId'] ?? '',
      description: json['description'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      gstRate: (json['gstRate'] ?? 18).toDouble(),
      gstAmount: (json['gstAmount'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'repairId': repairId,
      'description': description,
      'amount': amount,
      'gstRate': gstRate,
      'gstAmount': gstAmount,
      'total': total,
    };
  }
}

class InvoiceModel {
  final String id;
  final String invoiceNumber;
  final String customerId;
  final List<String> repairIds;
  final List<InvoiceItemModel> items;
  final DateTime issueDate;
  final DateTime? dueDate;
  final double subtotal;
  final double gstAmount;
  final double total;
  final String paymentStatus;
  final String? paymentMethod;
  final String? notes;
  final bool isSent;
  final DateTime createdAt;
  final DateTime updatedAt;

  InvoiceModel({
    required this.id,
    required this.invoiceNumber,
    required this.customerId,
    required this.repairIds,
    required this.items,
    required this.issueDate,
    this.dueDate,
    required this.subtotal,
    required this.gstAmount,
    required this.total,
    this.paymentStatus = 'pending',
    this.paymentMethod,
    this.notes,
    this.isSent = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      id: json['_id'] ?? '',
      invoiceNumber: json['invoiceNumber'] ?? '',
      customerId: json['customerId'] ?? '',
      repairIds: List<String>.from(json['repairs'] ?? []),
      items: List<InvoiceItemModel>.from(
        (json['items'] ?? []).map((x) => InvoiceItemModel.fromJson(x))
      ),
      issueDate: DateTime.parse(json['issueDate'] ?? DateTime.now().toString()),
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      gstAmount: (json['gstAmount'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
      paymentStatus: json['paymentStatus'] ?? 'pending',
      paymentMethod: json['paymentMethod'],
      notes: json['notes'],
      isSent: json['isSent'] ?? false,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'invoiceNumber': invoiceNumber,
      'customerId': customerId,
      'repairs': repairIds,
      'items': items.map((x) => x.toJson()).toList(),
      'issueDate': issueDate.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'subtotal': subtotal,
      'gstAmount': gstAmount,
      'total': total,
      'paymentStatus': paymentStatus,
      'paymentMethod': paymentMethod,
      'notes': notes,
    };
  }

  InvoiceModel copyWith({
    String? id,
    String? invoiceNumber,
    String? customerId,
    List<String>? repairIds,
    List<InvoiceItemModel>? items,
    DateTime? issueDate,
    DateTime? dueDate,
    double? subtotal,
    double? gstAmount,
    double? total,
    String? paymentStatus,
    String? paymentMethod,
    String? notes,
    bool? isSent,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InvoiceModel(
      id: id ?? this.id,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      customerId: customerId ?? this.customerId,
      repairIds: repairIds ?? this.repairIds,
      items: items ?? this.items,
      issueDate: issueDate ?? this.issueDate,
      dueDate: dueDate ?? this.dueDate,
      subtotal: subtotal ?? this.subtotal,
      gstAmount: gstAmount ?? this.gstAmount,
      total: total ?? this.total,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notes: notes ?? this.notes,
      isSent: isSent ?? this.isSent,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
