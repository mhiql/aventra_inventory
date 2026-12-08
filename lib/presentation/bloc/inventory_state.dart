import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';

abstract class InventoryState extends Equatable {
  const InventoryState();

  @override
  List<Object?> get props => [];
}

// Initial state
class InventoryInitial extends InventoryState {
  const InventoryInitial();
}

// Loading state
class InventoryLoading extends InventoryState {
  const InventoryLoading();
}

// Successful data state
class InventoryLoaded extends InventoryState {
  final List<Product> allProducts;
  final List<Product> visibleProducts;
  final String searchQuery;
  final bool onlyInStock;

  const InventoryLoaded({
    required this.allProducts,
    required this.visibleProducts,
    required this.searchQuery,
    required this.onlyInStock,
  });

  @override
  List<Object?> get props => [
        allProducts,
        visibleProducts,
        searchQuery,
        onlyInStock,
      ];
}

// Empty search/filter results
class InventoryEmpty extends InventoryState {
  final String searchQuery;
  final bool onlyInStock;

  const InventoryEmpty({
    required this.searchQuery,
    required this.onlyInStock,
  });

  @override
  List<Object?> get props => [searchQuery, onlyInStock];
}

// Error state
class InventoryError extends InventoryState {
  final String message;

  const InventoryError(this.message);

  @override
  List<Object?> get props => [message];
}
