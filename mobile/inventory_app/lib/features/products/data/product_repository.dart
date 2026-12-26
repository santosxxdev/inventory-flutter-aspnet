import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/storage/product_cache.dart';
import 'models/product.dart';

class ProductRepository {
  ProductRepository({required this.dio, required this.cache});

  final Dio dio;
  final ProductCache cache;

  /// Fetches products from the API and refreshes the offline cache.
  /// Falls back to cached data when the network request fails.
  Future<(List<Product>, bool fromCache)> getAll({String? search}) async {
    try {
      final res = await dio.get(
        ApiConstants.products,
        queryParameters: {if (search != null && search.isNotEmpty) 'search': search},
      );
      final products = (res.data as List)
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList();
      await cache.saveProducts(products.map((p) => p.toJson()).toList());
      return (products, false);
    } on DioException {
      final cached = await cache.readProducts();
      if (cached.isNotEmpty) {
        return (cached.map(Product.fromJson).toList(), true);
      }
      rethrow;
    }
  }

  Future<Product> create(Map<String, dynamic> body) async {
    final res = await dio.post(ApiConstants.products, data: body);
    return Product.fromJson(res.data as Map<String, dynamic>);
  }

  Future<Product> update(int id, Map<String, dynamic> body) async {
    final res = await dio.put('${ApiConstants.products}/$id', data: body);
    return Product.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> delete(int id) => dio.delete('${ApiConstants.products}/$id');
}
