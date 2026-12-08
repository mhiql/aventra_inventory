import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'injection_container.dart';
import 'presentation/bloc/inventory_bloc.dart';
import 'presentation/bloc/inventory_event.dart';
import 'presentation/pages/inventory_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  configureDependencies();

  runApp(const AventraInventoryApp());
}

class AventraInventoryApp extends StatelessWidget {
  const AventraInventoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aventra Inventory',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: BlocProvider(
        create: (_) => sl<InventoryBloc>()
          ..add(const LoadInventory()),
        child: const InventoryPage(),
      ),
    );
  }
}
