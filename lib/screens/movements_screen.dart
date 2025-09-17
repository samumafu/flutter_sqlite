import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/movement_provider.dart';

class MovementsScreen extends StatelessWidget {
  const MovementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MovementProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Historial de Movimientos')),
      body: FutureBuilder(
        future: provider.loadMovimientos(),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              provider.movimientos.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.movimientos.isEmpty) {
            return const Center(child: Text('No hay movimientos aún'));
          }
          return ListView.builder(
            itemCount: provider.movimientos.length,
            itemBuilder: (ctx, i) {
              final mov = provider.movimientos[i];
              return ListTile(
                leading: Icon(
                  mov.tipo == 'entrada'
                      ? Icons.arrow_downward
                      : Icons.arrow_upward,
                  color: mov.tipo == 'entrada' ? Colors.green : Colors.red,
                ),
                title: Text(
                    '${mov.tipo.toUpperCase()} - Cantidad: ${mov.cantidad}'),
                subtitle: Text('Fecha: ${mov.fecha}'),
              );
            },
          );
        },
      ),
    );
  }
}
