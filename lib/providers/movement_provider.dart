import 'package:flutter/foundation.dart';
import '../db/db_helper.dart';
import '../models/movement.dart';

class MovementProvider with ChangeNotifier {
  List<Movement> _movimientos = [];

  List<Movement> get movimientos => _movimientos;

  Future<void> loadMovimientos() async {
    final db = await DBHelper.database;
    final data = await db.query('movimientos', orderBy: 'fecha DESC');
    _movimientos = data.map((item) => Movement.fromMap(item)).toList();
    notifyListeners();
  }

  Future<void> addMovimiento(Movement movimiento) async {
    final db = await DBHelper.database;
    final id = await db.insert('movimientos', movimiento.toMap());
    movimiento.id = id;
    _movimientos.insert(0, movimiento); // lo agregamos al inicio de la lista
    notifyListeners();
  }
}
