import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../models/product.dart';

class ProductFormScreen extends StatefulWidget {
  final Product? producto;

  const ProductFormScreen({super.key, this.producto});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _nombre;
  late String _descripcion;
  late int _cantidad;
  late double _precio;

  @override
  void initState() {
    super.initState();
    _nombre = widget.producto?.nombre ?? '';
    _descripcion = widget.producto?.descripcion ?? '';
    _cantidad = widget.producto?.cantidad ?? 0;
    _precio = widget.producto?.precio ?? 0.0;
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final provider = Provider.of<ProductProvider>(context, listen: false);

      if (widget.producto == null) {
        provider.addProducto(Product(
          nombre: _nombre,
          descripcion: _descripcion,
          cantidad: _cantidad,
          precio: _precio,
        ));
      } else {
        provider.updateProducto(Product(
          id: widget.producto!.id,
          nombre: _nombre,
          descripcion: _descripcion,
          cantidad: _cantidad,
          precio: _precio,
        ));
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.producto == null
            ? 'Nuevo Producto'
            : 'Editar Producto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _nombre,
                decoration: const InputDecoration(labelText: 'Nombre'),
                validator: (value) =>
                    value!.isEmpty ? 'Ingresa un nombre' : null,
                onSaved: (value) => _nombre = value!,
              ),
              TextFormField(
                initialValue: _descripcion,
                decoration: const InputDecoration(labelText: 'Descripción'),
                onSaved: (value) => _descripcion = value!,
              ),
              TextFormField(
                initialValue: _cantidad.toString(),
                decoration: const InputDecoration(labelText: 'Cantidad'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    int.tryParse(value!) == null ? 'Ingresa un número' : null,
                onSaved: (value) => _cantidad = int.parse(value!),
              ),
              TextFormField(
                initialValue: _precio.toString(),
                decoration: const InputDecoration(labelText: 'Precio'),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (value) =>
                    double.tryParse(value!) == null ? 'Ingresa un número' : null,
                onSaved: (value) => _precio = double.parse(value!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveForm,
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
