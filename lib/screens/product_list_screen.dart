import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../providers/movement_provider.dart';
import '../models/product.dart';
import '../models/movement.dart';
import 'product_form_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  void _registrarMovimiento(BuildContext context, Product producto, String tipo) {
    final productProvider = Provider.of<ProductProvider>(context, listen: false);
    final movementProvider = Provider.of<MovementProvider>(context, listen: false);

    final cantidad = 1; // 👈 puedes hacerlo dinámico más tarde
    final nuevaCantidad =
        tipo == 'entrada' ? producto.cantidad + cantidad : producto.cantidad - cantidad;

    if (nuevaCantidad < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No hay suficiente stock')),
      );
      return;
    }

    // Actualizar producto
    productProvider.updateProducto(Product(
      id: producto.id,
      nombre: producto.nombre,
      descripcion: producto.descripcion,
      cantidad: nuevaCantidad,
      precio: producto.precio,
    ));

    // Registrar movimiento
    movementProvider.addMovimiento(Movement(
      productoId: producto.id!,
      tipo: tipo,
      cantidad: cantidad,
      fecha: DateTime.now().toIso8601String(),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.pushNamed(context, '/movimientos');
            },
          ),
        ],
      ),
      body: FutureBuilder(
        future: provider.loadProductos(),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              provider.productos.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.productos.isEmpty) {
            return const Center(child: Text('No hay productos aún'));
          }
          return ListView.builder(
            itemCount: provider.productos.length,
            itemBuilder: (ctx, i) {
              final producto = provider.productos[i];
              return ListTile(
                title: Text(producto.nombre),
                subtitle:
                    Text("Stock: ${producto.cantidad} - \$${producto.precio}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.add_circle, color: Colors.green),
                      onPressed: () {
                        _registrarMovimiento(context, producto, 'entrada');
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.remove_circle, color: Colors.red),
                      onPressed: () {
                        _registrarMovimiento(context, producto, 'salida');
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductFormScreen(producto: producto),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        provider.deleteProducto(producto.id!);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductFormScreen()),
          );
        },
      ),
    );
  }
}
