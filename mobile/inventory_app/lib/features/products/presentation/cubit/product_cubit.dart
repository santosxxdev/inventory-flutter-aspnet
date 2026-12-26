import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/category_repository.dart';
import '../../data/models/category.dart';
import '../../data/models/product.dart';
import '../../data/product_repository.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit({required this.products, required this.categories})
      : super(const ProductState());

  final ProductRepository products;
  final CategoryRepository categories;

  Future<void> load({String? search}) async {
    emit(state.copyWith(status: ProductStatus.loading));
    try {
      final cats = await categories.getAll();
      final (items, fromCache) = await products.getAll(search: search);
      emit(state.copyWith(
        status: ProductStatus.loaded,
        products: items,
        categories: cats,
        fromCache: fromCache,
      ));
    } on DioException catch (e) {
      emit(state.copyWith(status: ProductStatus.error, error: _message(e)));
    }
  }

  Future<bool> save({
    int? id,
    required String name,
    String? description,
    required double price,
    required int quantity,
    required int categoryId,
  }) async {
    final body = {
      'name': name,
      'description': description,
      'price': price,
      'quantity': quantity,
      'categoryId': categoryId,
    };
    try {
      if (id == null) {
        await products.create(body);
      } else {
        await products.update(id, body);
      }
      await load();
      return true;
    } on DioException catch (e) {
      emit(state.copyWith(error: _message(e)));
      return false;
    }
  }

  Future<void> delete(int id) async {
    try {
      await products.delete(id);
      await load();
    } on DioException catch (e) {
      emit(state.copyWith(error: _message(e)));
    }
  }

  String _message(DioException e) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) return data['message'] as String;
    return 'Network error. Showing cached data if available.';
  }
}
