import 'package:equatable/equatable.dart';

class Category extends Equatable {
  const Category({required this.id, required this.name, this.productCount = 0});

  final int id;
  final String name;
  final int productCount;

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json['id'] as int,
        name: json['name'] as String,
        productCount: (json['productCount'] as int?) ?? 0,
      );

  @override
  List<Object?> get props => [id, name, productCount];
}
