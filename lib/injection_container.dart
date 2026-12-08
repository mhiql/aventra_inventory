import 'package:get_it/get_it.dart';

import 'data/datasources/local_product_data_source.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/repositories/product_repository.dart';
import 'domain/usecases/get_products.dart';
import 'domain/usecases/set_product_load_failure.dart';
import 'presentation/bloc/inventory_bloc.dart';

final sl = GetIt.instance;

void configureDependencies() {
  // Data source
  sl.registerLazySingleton<LocalProductDataSource>(
    () => LocalProductDataSource(),
  );

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );

  // Use cases
  sl.registerLazySingleton<GetProducts>(
    () => GetProducts(sl()),
  );

  sl.registerLazySingleton<SetProductLoadFailure>(
    () => SetProductLoadFailure(sl()),
  );

  // BLoC
  sl.registerFactory<InventoryBloc>(
    () => InventoryBloc(
      getProducts: sl(),
      setProductLoadFailure: sl(),
    ),
  );
}
