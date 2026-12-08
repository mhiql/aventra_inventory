import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/inventory_bloc.dart';
import '../bloc/inventory_event.dart';
import '../bloc/inventory_state.dart';
import '../widgets/inventory_summary_card.dart';
import '../widgets/product_card.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  final TextEditingController _searchController =
      TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Inventory Management',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        actions: [
          TextButton.icon(
            onPressed: () {
              context.read<InventoryBloc>().add(
                    const ToggleInventoryFailure(true),
                  );
            },
            icon: const Icon(Icons.bug_report_outlined),
            label: const Text('Test Error'),
          ),
        ],
      ),
      body: BlocBuilder<InventoryBloc, InventoryState>(
        builder: (context, state) {
          final onlyInStock = state is InventoryLoaded
              ? state.onlyInStock
              : state is InventoryEmpty
                  ? state.onlyInStock
                  : false;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Overview',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                // Search field
                TextField(
                  controller: _searchController,
                  onChanged: (query) {
                    context.read<InventoryBloc>().add(
                          SearchInventory(query),
                        );
                  },
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // Stock filter
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Show in-stock products only',
                    style: TextStyle(fontSize: 14),
                  ),
                  value: onlyInStock,
                  onChanged: (value) {
                    context.read<InventoryBloc>().add(
                          ToggleStockFilter(value),
                        );
                  },
                ),

                const SizedBox(height: 12),

                Expanded(
                  child: _buildContent(state),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(InventoryState state) {
    if (state is InventoryInitial ||
        state is InventoryLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state is InventoryError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 55,
            ),
            const SizedBox(height: 16),
            const Text(
              'Something went wrong',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              state.message,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // Clear simulated failure and retry.
                context.read<InventoryBloc>().add(
                      const ToggleInventoryFailure(false),
                    );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state is InventoryEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.inventory_2_outlined,
              size: 55,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            const Text(
              'No products found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              state.searchQuery.isNotEmpty
                  ? 'Try searching with another keyword.'
                  : 'No products match your current filter.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    if (state is InventoryLoaded) {
      final totalProducts = state.allProducts.length;

      final inStockProducts = state.allProducts
          .where((product) => product.stock > 0)
          .length;

      return Column(
        children: [
          // Summary cards
          Row(
            children: [
              InventorySummaryCard(
                title: 'Total Products',
                value: '$totalProducts',
                icon: Icons.inventory_2_outlined,
                color: Colors.blue,
              ),
              const SizedBox(width: 12),
              InventorySummaryCard(
                title: 'In Stock',
                value: '$inStockProducts',
                icon: Icons.check_circle_outline,
                color: Colors.green,
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Products',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${state.visibleProducts.length} items',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Product list
          Expanded(
            child: ListView.builder(
              itemCount: state.visibleProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: state.visibleProducts[index],
                );
              },
            ),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }
}
