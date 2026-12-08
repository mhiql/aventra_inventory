import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/set_product_load_failure.dart';
import 'inventory_event.dart';
import 'inventory_state.dart';

class InventoryBloc extends Bloc<InventoryEvent, InventoryState> {
  final GetProducts getProducts;
  final SetProductLoadFailure setProductLoadFailure;

  List<Product> _allProducts = [];

  String _searchQuery = '';
  bool _onlyInStock = false;

  InventoryBloc({
    required this.getProducts,
    required this.setProductLoadFailure,
  }) : super(const InventoryInitial()) {
    on<LoadInventory>(_onLoadInventory);
    on<SearchInventory>(_onSearchInventory);
    on<ToggleStockFilter>(_onToggleStockFilter);
    on<ToggleInventoryFailure>(_onToggleInventoryFailure);
  }

  // Load products from repository
  Future<void> _onLoadInventory(
    LoadInventory event,
    Emitter<InventoryState> emit,
  ) async {
    await _loadProducts(emit);
  }

  // Search products
  void _onSearchInventory(
    SearchInventory event,
    Emitter<InventoryState> emit,
  ) {
    _searchQuery = event.query;

    if (state is InventoryLoaded || state is InventoryEmpty) {
      _emitFilteredProducts(emit);
    }
  }

  // Filter available stock
  void _onToggleStockFilter(
    ToggleStockFilter event,
    Emitter<InventoryState> emit,
  ) {
    _onlyInStock = event.onlyInStock;

    if (state is InventoryLoaded || state is InventoryEmpty) {
      _emitFilteredProducts(emit);
    }
  }

  // Trigger or disable simulated failure
  Future<void> _onToggleInventoryFailure(
    ToggleInventoryFailure event,
    Emitter<InventoryState> emit,
  ) async {
    setProductLoadFailure(event.shouldFail);

    await _loadProducts(emit);
  }

  // Retrieve products asynchronously
  Future<void> _loadProducts(
    Emitter<InventoryState> emit,
  ) async {
    emit(const InventoryLoading());

    try {
      _allProducts = await getProducts();

      _emitFilteredProducts(emit);
    } catch (error) {
      emit(
        InventoryError(
          error.toString().replaceFirst('Exception: ', ''),
        ),
      );
    }
  }

  // Apply search and stock filters
  void _emitFilteredProducts(
    Emitter<InventoryState> emit,
  ) {
    final filteredProducts = _allProducts.where((product) {
      final matchesSearch = product.name
          .toLowerCase()
          .contains(_searchQuery.trim().toLowerCase());

      final matchesStock =
          !_onlyInStock || product.stock > 0;

      return matchesSearch && matchesStock;
    }).toList();

    if (filteredProducts.isEmpty) {
      emit(
        InventoryEmpty(
          searchQuery: _searchQuery,
          onlyInStock: _onlyInStock,
        ),
      );
    } else {
      emit(
        InventoryLoaded(
          allProducts: _allProducts,
          visibleProducts: filteredProducts,
          searchQuery: _searchQuery,
          onlyInStock: _onlyInStock,
        ),
      );
    }
  }
}
