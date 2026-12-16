import 'package:beats_app/src/models/producto_models.dart';
import 'package:flutter/material.dart';

class ProductosProvider extends ChangeNotifier {
  final List<ProductoModel> _productos = [];
  final List<ProductoModel> _bolsa = [];

  ProductosProvider() {
    _cargarProductos();
  }

  List<ProductoModel> get productos => _productos;
  List<ProductoModel> get bolsa => _bolsa;
  int get cantidadEnBolsa => _bolsa.length;
  double get totalBolsa {
    double total = 0;
    for (var prod in _bolsa) {
      total += prod.precio;
    }
    return total;
  }

  void agregarABolsa(ProductoModel producto) {
    _bolsa.add(producto);
    notifyListeners();
  }

  void quitarUltimoDeBolsa(ProductoModel producto) {
    final indice = _bolsa.lastIndexOf(producto);
    if (indice != -1) {
      _bolsa.removeAt(indice);
      notifyListeners();
    }
  }

  void quitarEnIndice(int indice) {
    if (indice >= 0 && indice < _bolsa.length) {
      _bolsa.removeAt(indice);
      notifyListeners();
    }
  }

  void vaciarBolsa() {
    _bolsa.clear();
    notifyListeners();
  }

  void _cargarProductos() {
    final prod1 = ProductoModel(
      nombre: 'Beats Studio3 Wireless',
      titulo: 'Warriors',
      subtitulo: 'Royal Blue',
      precio: 349.95,
      bateria: 45,
      color: 0xff08399B,
      favorito: false,
      url: 'blue.png',
    );

    final prod2 = ProductoModel(
      nombre: 'Studio3 Wireless',
      titulo: 'Warriors',
      subtitulo: 'Royal Red',
      precio: 300.95,
      bateria: 30,
      color: 0xff922325,
      favorito: false,
      url: 'black-red.png',
    );

    final prod3 = ProductoModel(
      nombre: 'Beats Wireless',
      titulo: 'Fighter',
      subtitulo: 'Space Grey',
      precio: 449.95,
      bateria: 50,
      color: 0xff252525,
      favorito: false,
      url: 'black.png',
    );

    final prod4 = ProductoModel(
      nombre: 'Beats Studio3 Wireless',
      titulo: 'Finest',
      subtitulo: 'Royal Gold',
      precio: 239.95,
      bateria: 25,
      color: 0xffC7B29B,
      favorito: false,
      url: 'gold.png',
    );

    final prod5 = ProductoModel(
      nombre: 'Beats Studio3',
      titulo: 'Warriors',
      subtitulo: 'Royal Red',
      precio: 349.95,
      bateria: 45,
      color: 0xffD84C3B,
      favorito: false,
      url: 'red.png',
    );

    final prod6 = ProductoModel(
      nombre: 'Beats Studio3',
      titulo: 'Warriors',
      subtitulo: 'Royal Teal',
      precio: 349.95,
      bateria: 45,
      color: 0xff23526D,
      favorito: false,
      url: 'teal.png',
    );

    _productos.addAll([prod1, prod2, prod3, prod4, prod5, prod6]);
  }
}
