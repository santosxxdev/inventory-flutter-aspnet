import 'package:dio/dio.dart';

import '../../../core/constants/api_constants.dart';
import 'models/category.dart';

class CategoryRepository {
  CategoryRepository(this.dio);

  final Dio dio;

  Future<List<Category>> getAll() async {
    final res = await dio.get(ApiConstants.categories);
    return (res.data as List)
        .map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<Category> create(String name) async {
    final res = await dio.post(ApiConstants.categories, data: {'name': name});
    return Category.fromJson(res.data as Map<String, dynamic>);
  }
}
