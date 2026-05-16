// lib/data/models/customer_model.dart
class CustomerModel {
  final String id;
  final String name;
  final String phone;
  final String? email;
  final String? address;
  final String? city;
  final String? state;
  final String? postalCode;
  final String? gstNumber;
  final int totalRepairs;
  final double totalSpent;
  final String? notes;
  final List<String> tags;
  final bool isActive;
  final DateTime? lastRepairDate;
  final DateTime createdAt;

  CustomerModel({
    required this.id,
    required this.name,
    required this.phone,
    this.email,
    this.address,
    this.city,
    this.state,
    this.postalCode,
    this.gstNumber,
    this.totalRepairs = 0,
    this.totalSpent = 0.0,
    this.notes,
    this.tags = const [],
    this.isActive = true,
    this.lastRepairDate,
    required this.createdAt,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'],
      address: json['address'],
      city: json['city'],
      state: json['state'],
      postalCode: json['postalCode'],
      gstNumber: json['gstNumber'],
      totalRepairs: json['totalRepairs'] ?? 0,
      totalSpent: (json['totalSpent'] ?? 0).toDouble(),
      notes: json['notes'],
      tags: List<String>.from(json['tags'] ?? []),
      isActive: json['isActive'] ?? true,
      lastRepairDate: json['lastRepairDate'] != null 
        ? DateTime.parse(json['lastRepairDate']) 
        : null,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'gstNumber': gstNumber,
      'notes': notes,
      'tags': tags,
    };
  }

  CustomerModel copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    String? address,
    String? city,
    String? state,
    String? postalCode,
    String? gstNumber,
    int? totalRepairs,
    double? totalSpent,
    String? notes,
    List<String>? tags,
    bool? isActive,
    DateTime? lastRepairDate,
    DateTime? createdAt,
  }) {
    return CustomerModel(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      gstNumber: gstNumber ?? this.gstNumber,
      totalRepairs: totalRepairs ?? this.totalRepairs,
      totalSpent: totalSpent ?? this.totalSpent,
      notes: notes ?? this.notes,
      tags: tags ?? this.tags,
      isActive: isActive ?? this.isActive,
      lastRepairDate: lastRepairDate ?? this.lastRepairDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
