import 'package:flutter_test/flutter_test.dart';
import 'package:aventra_inventory/data/datasources/local_product_data_source.dart';
import 'package:aventra_inventory/data/repositories/product_repository_impl.dart';
import 'package:aventra_inventory/domain/usecases/get_products.dart';
import 'package:aventra_inventory/domain/usecases/set_product_load_failure.dart';
import 'package:aventra_inventory/presentation/bloc/inventory_bloc.dart';
import 'package:aventra_inventory/presentation/bloc/inventory_event.dart';
import 'package:aventra_inventory/presentation/bloc/inventory_state.dart';

void main() {
  late InventoryBloc inventoryBloc;

  setUp(() {
    final dataSource = LocalProductDataSource();
    final repository = ProductRepositoryImpl(dataSource);

    inventoryBloc = InventoryBloc(
      getProducts: GetProducts(repository),
      setProductLoadFailure: SetProductLoadFailure(repository),
    );
  });

  tearDown(() async {
    await inventoryBloc.close();
  });

  // Test 1: Load all products successfully.
  test('loads all six products successfully', () async {
    inventoryBloc.add(const LoadInventory());

    await expectLater(
      inventoryBloc.stream,
      emitsInOrder([
        isA<InventoryLoading>(),
        isA<InventoryLoaded>().having(
          (state) => state.allProducts.length,
          'product count',
          6,
        ),
      ]),
    );
  });

  // Test 2: Search products without case sensitivity.
  test('searches products without case sensitivity', () async {
    inventoryBloc.add(const LoadInventory());

    await inventoryBloc.stream.firstWhere(
      (state) => state is InventoryLoaded,
    );

    inventoryBloc.add(const SearchInventory('LAPTOP'));

    final state = await inventoryBloc.stream.firstWhere(
      (state) => state is InventoryLoaded,
    );

    final loadedState = state as InventoryLoaded;

    expect(loadedState.visibleProducts.length, 1);
    expect(loadedState.visibleProducts.first.name, 'Laptop');
  });

  // Test 3: Show only products that are in stock.
  test('filters to show only in-stock products', () async {
    inventoryBloc.add(const LoadInventory());

    await inventoryBloc.stream.firstWhere(
      (state) => state is InventoryLoaded,
    );

    inventoryBloc.add(const ToggleStockFilter(true));

    final state = await inventoryBloc.stream.firstWhere(
      (state) => state is InventoryLoaded,
    );

    final loadedState = state as InventoryLoaded;

    expect(loadedState.visibleProducts.length, 4);

    expect(
      loadedState.visibleProducts.every(
        (product) => product.stock > 0,
      ),
      isTrue,
    );
  });

  // Test 4: Show empty state when no products match.
  test('emits empty state when no products match search', () async {
    inventoryBloc.add(const LoadInventory());

    await inventoryBloc.stream.firstWhere(
      (state) => state is InventoryLoaded,
    );

    inventoryBloc.add(
      const SearchInventory('NotExistingProduct'),
    );

    final state = await inventoryBloc.stream.firstWhere(
      (state) => state is InventoryEmpty,
    );

    final emptyState = state as InventoryEmpty;

    expect(emptyState.searchQuery, 'NotExistingProduct');
  });
}
