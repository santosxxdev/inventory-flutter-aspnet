part of 'product_cubit.dart';

enum ProductStatus { initial, loading, loaded, error }

class ProductState extends Equatable {
  const ProductState({
    this.status = ProductStatus.initial,
    this.products = const [],
    this.categories = const [],
    this.fromCache = false,
    this.error,
  });

  final ProductStatus status;
  final List<Product> products;
  final List<Category> categories;
  final bool fromCache;
  final String? error;

  ProductState copyWith({
    ProductStatus? status,
    List<Product>? products,
    List<Category>? categories,
    bool? fromCache,
    String? error,
  }) =>
      ProductState(
        status: status ?? this.status,
        products: products ?? this.products,
        categories: categories ?? this.categories,
        fromCache: fromCache ?? this.fromCache,
        error: error,
      );

  @override
  List<Object?> get props => [status, products, categories, fromCache, error];
}
