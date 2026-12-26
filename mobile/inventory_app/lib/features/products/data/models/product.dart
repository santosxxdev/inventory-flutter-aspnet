import 'package:equatable/equatable.dart';

class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.quantity,
    required this.categoryId,
    required this.categoryName,
    this.createdAt,
  });

  final int id;
  final String name;
  final String? description;
  final double price;
  final int quantity;
  final int categoryId;
  final String categoryName;
  final DateTime? createdAt;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as int,
        name: json['name'] as String,
        description: json['description'] as String?,
        price: (json['price'] as num).toDouble(),
        quantity: json['quantity'] as int,
        categoryId: json['categoryId'] as int,
        categoryName: (json['categoryName'] as String?) ?? '',
        createdAt: json['createdAt'] != null
            ? DateTime.tryParse(json['createdAt'] as String)
            : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'price': price,
        'quantity': quantity,
        'categoryId': categoryId,
        'categoryName': categoryName,
        'createdAt': createdAt?.toIso8601String(),
      };

  @override
  List<Object?> get props =>
      [id, name, description, price, quantity, categoryId, categoryName];
}
