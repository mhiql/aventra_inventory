import 'package:equatable/equatable.dart';

abstract class InventoryEvent extends Equatable {
  const InventoryEvent();

  @override
  List<Object?> get props => [];
}

// Load products
class LoadInventory extends InventoryEvent {
  const LoadInventory();
}

// Search products by name
class SearchInventory extends InventoryEvent {
  final String query;

  const SearchInventory(this.query);

  @override
  List<Object?> get props => [query];
}

// Filter products with available stock
class ToggleStockFilter extends InventoryEvent {
  final bool onlyInStock;

  const ToggleStockFilter(this.onlyInStock);

  @override
  List<Object?> get props => [onlyInStock];
}

// Simulate a loading failure
class ToggleInventoryFailure extends InventoryEvent {
  final bool shouldFail;

  const ToggleInventoryFailure(this.shouldFail);

  @override
  List<Object?> get props => [shouldFail];
}
