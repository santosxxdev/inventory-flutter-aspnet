import 'dart:convert';

import 'package:hive/hive.dart';

/// Offline-first cache: stores the last fetched products list as JSON in Hive
/// so the app can display data when there is no network connection.
class ProductCache {
  static const _boxName = 'cache_box';
  static const _productsKey = 'products';

  Future<Box> _box() async => Hive.openBox(_boxName);

  Future<void> saveProducts(List<Map<String, dynamic>> products) async {
    final box = await _box();
    await box.put(_productsKey, jsonEncode(products));
  }

  Future<List<Map<String, dynamic>>> readProducts() async {
    final box = await _box();
    final raw = box.get(_productsKey) as String?;
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.cast<Map<String, dynamic>>();
  }

  Future<void> clear() async {
    final box = await _box();
    await box.delete(_productsKey);
  }
}
