import 'package:beats_app/src/models/producto_models.dart';
import 'package:beats_app/src/provider/productos.provider.dart';
import 'package:beats_app/src/widget/feedback_compra.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class CardsView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final productosProv = Provider.of<ProductosProvider>(context);
    return SizedBox(
      width: double.infinity,
      height: 460.0,
      child: PageView(
        controller: PageController(viewportFraction: 0.9),
        //children: [_Card(), _Card()],
        children: productosProv.productos.map((prod) => _Card(prod)).toList(),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  ProductoModel prod;

  _Card(this.prod);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Row(
          children: [
            _PrimeraDescripcion(prod),
            SizedBox(width: 60),
            _TarjetaDescripcion(prod),
          ],
        ),
        Positioned(
          top: 90,
          left: 50,
          child: Image(image: AssetImage('assets/${prod.url}'), width: 160),
        ),
      ],
    );
  }
}

// ignore: must_be_immutable
class _PrimeraDescripcion extends StatelessWidget {
  ProductoModel prod;
  _PrimeraDescripcion(this.prod);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(10.0),
      child: RotatedBox(
        quarterTurns: 3,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(FontAwesomeIcons.batteryFull, size: 15.0),
            SizedBox(width: 10.0),
            Text(
              '${prod.bateria}-Hour Battery',
              style: TextStyle(fontSize: 12.0),
            ),
            SizedBox(width: 30.0),
            FaIcon(FontAwesomeIcons.wifi, size: 15.0),
            SizedBox(width: 10.0),
            Text('Wireless', style: TextStyle(fontSize: 12.0)),
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class _TarjetaDescripcion extends StatelessWidget {
  ProductoModel prod;
  _TarjetaDescripcion(this.prod);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(30),
        child: Container(
          width: size.width * 0.55,
          height: 340.0,
          color: Color(prod.color),
          child: Column(
            children: [
              SizedBox(height: 25.0),
              Expanded(
                child: SingleChildScrollView(
                  child: RotatedBox(
                    quarterTurns: 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          prod.titulo,
                          style: TextStyle(
                            color: Colors.white24,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          prod.subtitulo,
                          style: TextStyle(
                            color: Colors.white24,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(10.0),
                child: Row(
                  children: [
                    Text(prod.nombre, style: TextStyle(color: Colors.white)),
                    Spacer(),
                    FaIcon(
                      FontAwesomeIcons.heart,
                      color: Colors.white,
                      size: 15,
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: 75.0,
                    child: Text(
                      '\$${prod.precio}',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Provider.of<ProductosProvider>(
                        context,
                        listen: false,
                      ).agregarABolsa(prod);
                    },
                    child: Container(
                      width: 116,
                      height: 45,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'Add to bag',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
