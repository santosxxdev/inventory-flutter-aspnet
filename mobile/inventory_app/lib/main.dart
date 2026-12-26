import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/network/dio_client.dart';
import 'core/storage/product_cache.dart';
import 'core/storage/token_storage.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/products/data/category_repository.dart';
import 'features/products/data/product_repository.dart';
import 'features/products/presentation/cubit/product_cubit.dart';
import 'features/products/presentation/pages/products_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // --- Composition root: wire up dependencies once ---
  final tokenStorage = TokenStorage(const FlutterSecureStorage());
  final dioClient = DioClient(tokenStorage);
  final cache = ProductCache();

  final authRepository =
      AuthRepository(dio: dioClient.dio, tokenStorage: tokenStorage);
  final productRepository =
      ProductRepository(dio: dioClient.dio, cache: cache);
  final categoryRepository = CategoryRepository(dioClient.dio);

  runApp(InventoryApp(
    authRepository: authRepository,
    productRepository: productRepository,
    categoryRepository: categoryRepository,
  ));
}

class InventoryApp extends StatelessWidget {
  const InventoryApp({
    super.key,
    required this.authRepository,
    required this.productRepository,
    required this.categoryRepository,
  });

  final AuthRepository authRepository;
  final ProductRepository productRepository;
  final CategoryRepository categoryRepository;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit(authRepository)..checkSession()),
        BlocProvider(
          create: (_) => ProductCubit(
            products: productRepository,
            categories: categoryRepository,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Inventory',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF1F3A5F),
          useMaterial3: true,
        ),
        home: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            switch (state.status) {
              case AuthStatus.authenticated:
                return const ProductsPage();
              case AuthStatus.unknown:
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              default:
                return const LoginPage();
            }
          },
        ),
      ),
    );
  }
}
