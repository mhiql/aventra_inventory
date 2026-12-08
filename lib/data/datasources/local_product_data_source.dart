import '../models/product_model.dart';

class LocalProductDataSource {
  bool _shouldFail = false;

  void setShouldFail(bool value) {
    _shouldFail = value;
  }

  Future<List<ProductModel>> getProducts() async {
    // Simulate network loading delay
    await Future.delayed(const Duration(seconds: 2));

    // Simulate an API failure
    if (_shouldFail) {
      throw Exception('Failed to load products. Please try again.');
    }

    return const [
      ProductModel(
        id: 1,
        name: 'Laptop',
        price: 2500,
        stock: 5,
      ),
      ProductModel(
        id: 2,
        name: 'Mouse',
        price: 50,
        stock: 0,
      ),
      ProductModel(
        id: 3,
        name: 'Keyboard',
        price: 120,
        stock: 8,
      ),
      ProductModel(
        id: 4,
        name: 'Monitor',
        price: 799,
        stock: 3,
      ),
      ProductModel(
        id: 5,
        name: 'USB Cable',
        price: 20,
        stock: 0,
      ),
      ProductModel(
        id: 6,
        name: 'Webcam',
        price: 150,
        stock: 4,
      ),
    ];
  }
}
