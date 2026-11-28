import 'package:flutter/material.dart';
import 'package:mvvm_app/ui/productos/view_models/productos_view_model.dart';

class MisProductosPantalla extends StatefulWidget {
  const MisProductosPantalla({super.key, required this.viewModel});

  final ProductosViewModel viewModel;

  @override
  State<MisProductosPantalla> createState() => _MisProductosPantallaState();
}

class _MisProductosPantallaState extends State<MisProductosPantalla> {
  @override
  void dispose() {
    widget.viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;

    return Scaffold(
      appBar: AppBar(title: const Text('Mis productos campesino')),
      body: ListenableBuilder(
        listenable: vm,
        builder: (context, _) {
          final error = vm.error;
          final productos = vm.productos;

          if (error != null) {
            return Center(child: Text(error));
          }

          if (productos == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productos.isEmpty) {
            return const Center(child: Text('Aún no tienes productos publicados.'));
          }

          return ListView.builder(
            itemCount: productos.length,
            itemBuilder: (context, index) {
              final producto = productos[index];

              return ListTile(
                title: Text(producto.nombre),
                subtitle: Text('Stock: ${producto.stock} ${producto.unidad}'),
              );
            },
          );
        },
      ),
    );
  }
}