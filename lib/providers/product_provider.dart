import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart' as sql;
import '../db/db_helper.dart';
import '../models/product.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _productos = [];

  List<Product> get productos => _productos;

  Future<void> loadProductos() async {
    final db = await DBHelper.database;
    final data = await db.query('productos');
    _productos = data.map((item) => Product.fromMap(item)).toList();
    notifyListeners();
  }

  Future<void> addProducto(Product producto) async {
    final db = await DBHelper.database;
    final id = await db.insert('productos', producto.toMap(),
        conflictAlgorithm: sql.ConflictAlgorithm.replace);
    producto.id = id;
    _productos.add(producto);
    notifyListeners();
  }

  Future<void> updateProducto(Product producto) async {
    final db = await DBHelper.database;
    await db.update(
      'productos',
      producto.toMap(),
      where: 'id = ?',
      whereArgs: [producto.id],
    );
    final index = _productos.indexWhere((p) => p.id == producto.id);
    if (index != -1) {
      _productos[index] = producto;
      notifyListeners();
    }
  }

  Future<void> deleteProducto(int id) async {
    final db = await DBHelper.database;
    await db.delete('productos', where: 'id = ?', whereArgs: [id]);
    _productos.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}
