
import 'package:mvvm_app/data/repositories/datos_exception.dart';
import 'package:mvvm_app/data/services/productos_service.dart';
import 'package:mvvm_app/domain/models/producto.dart';

class ProductosRepository {
  ProductosRepository(this._service);

  final ProductosService _service;

  Stream<List<Producto>> observar() {
    return _service.observar().map(
      (datos) => [for (final doc in datos.docs) Producto.fromDoc(doc)],
    );
  }

  Stream<List<Producto>> observarPorDueno(String uid) {
    return _service.observarPorDueno(uid).map(
      (resultado) => [
        for (final doc in resultado.docs) Producto.fromDoc(doc),
      ],
    );
  }

  Future<void> agregar(String nombre, int precio) {
    return proteger(
      () => _service.agregar({
        'nombre': nombre,
        'precio': precio,
        'disponible': true,
      }),
    );
  }

  Future<void> cambiarDisponible(String id, bool disponible) {
    return proteger(() => _service.actualizar(id, {'disponible': disponible}));
  }

  Future<void> borrar(String id) => proteger(() => _service.borrar(id));
  
}