import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/product_provider.dart';
import 'providers/movement_provider.dart';
import 'screens/product_list_screen.dart';
import 'screens/movements_screen.dart';

void main() {
  runApp(const InventarioApp());
}

class InventarioApp extends StatelessWidget {
  const InventarioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => MovementProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Inventario',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const ProductListScreen(),
        routes: {
          '/movimientos': (_) => const MovementsScreen(),
        },
      ),
    );
  }
}
