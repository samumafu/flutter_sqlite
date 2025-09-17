class Product {
  int? id;
  String nombre;
  String descripcion;
  int cantidad;
  double precio;

  Product({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.cantidad,
    required this.precio,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'descripcion': descripcion,
      'cantidad': cantidad,
      'precio': precio,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      nombre: map['nombre'],
      descripcion: map['descripcion'],
      cantidad: map['cantidad'],
      precio: map['precio'],
    );
  }
}
