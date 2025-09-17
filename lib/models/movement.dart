class Movement {
  int? id;
  int productoId;
  String tipo; // "entrada" o "salida"
  int cantidad;
  String fecha;

  Movement({
    this.id,
    required this.productoId,
    required this.tipo,
    required this.cantidad,
    required this.fecha,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'productoId': productoId,
      'tipo': tipo,
      'cantidad': cantidad,
      'fecha': fecha,
    };
  }

  factory Movement.fromMap(Map<String, dynamic> map) {
    return Movement(
      id: map['id'],
      productoId: map['productoId'],
      tipo: map['tipo'],
      cantidad: map['cantidad'],
      fecha: map['fecha'],
    );
  }
}
