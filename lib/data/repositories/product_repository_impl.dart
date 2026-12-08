import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/local_product_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final LocalProductDataSource dataSource;

  ProductRepositoryImpl(this.dataSource);

  @override
  Future<List<Product>> getProducts() async {
    return await dataSource.getProducts();
  }

  @override
  void setShouldFail(bool value) {
    dataSource.setShouldFail(value);
  }
}
