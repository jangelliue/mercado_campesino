import 'package:cloud_firestore/cloud_firestore.dart';

class Producto {
  const Producto({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.disponible,
    this.pendiente = false,
    this.duenoId,
    this.unidad = '',
    this.stock = 0,
    this.descripcion = '',
  });

  final String id;
  final String nombre;
  final int precio;
  final bool disponible;
  final bool pendiente;

  final String? duenoId;
  final String unidad;
  final int stock;
  final String descripcion;

  factory Producto.fromDoc(
      DocumentSnapshot<Map<String, dynamic>> doc,
    ) {
      final datos = doc.data();

      if (datos == null) {
        throw StateError('El documento ${doc.id} no tiene datos.');
      }

      return Producto(
        id: doc.id,
        nombre: datos['nombre'] as String,
        precio: datos['precio'] as int,
        disponible: datos['disponible'] as bool,
        pendiente: doc.metadata.hasPendingWrites,
        duenoId: datos['duenoId'] as String?,
        unidad: datos['unidad'] as String? ?? '',
        stock: datos['stock'] as int? ?? 0,
        descripcion: datos['descripcion'] as String? ?? '',
      );
    }
  }