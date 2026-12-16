import 'package:beats_app/src/provider/productos.provider.dart';
import 'package:beats_app/src/widget/feedback_compra.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final productosProv = Provider.of<ProductosProvider>(context);
    return Container(
      width: double.infinity,
      color: Colors.transparent,
      child: Row(
        children: [
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.arrowLeft, size: 20),
            onPressed: () {},
          ),
          Spacer(),
          IconButton(
            icon: const FaIcon(FontAwesomeIcons.search, size: 20),
            onPressed: () {},
          ),

          Stack(
            children: [
              IconButton(
                icon: const FaIcon(FontAwesomeIcons.shoppingBag, size: 20),
                onPressed: () => mostrarDialogoCompra(context),
              ),
              Container(
                width: 20.0,
                height: 20.0,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Center(
                  child: Text(
                    '${productosProv.cantidadEnBolsa}',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),

          IconButton(
            icon: const FaIcon(FontAwesomeIcons.ellipsisVertical, size: 20),
            onPressed: () {},
          ),
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(15.0),
            child: Container(width: 50.0, height: 50.0, color: Colors.blue),
          ),
          SizedBox(width: 15.0),
        ],
      ),
    );
  }
}
