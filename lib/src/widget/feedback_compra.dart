import 'package:beats_app/src/provider/productos.provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void mostrarDialogoCompra(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => _DialogoCompra(parentContext: context),
  );
}

class _DialogoCompra extends StatelessWidget {
  final BuildContext parentContext;

  const _DialogoCompra({required this.parentContext});

  @override
  Widget build(BuildContext context) {
    final productosProv = Provider.of<ProductosProvider>(context);

    if (productosProv.bolsa.isEmpty) {
      return AlertDialog(
        title: const Text('Bolsa vacía'),
        content: const Text(
          'Añade algún auricular a la bolsa antes de comprar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      );
    }

    return AlertDialog(
      title: const Text('Confirmar compra'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < productosProv.bolsa.length; i++)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '• ${productosProv.bolsa[i].nombre} (\$${productosProv.bolsa[i].precio.toStringAsFixed(2)})',
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.red,
                      size: 20,
                    ),
                    onPressed: () => productosProv.quitarEnIndice(i),
                  ),
                ],
              ),
            const SizedBox(height: 12),
            Text(
              'Total: \$${productosProv.totalBolsa.toStringAsFixed(2)}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () {
            final cantidad = productosProv.cantidadEnBolsa;
            productosProv.vaciarBolsa();
            Navigator.pop(context);
            ScaffoldMessenger.of(parentContext).showSnackBar(
              SnackBar(
                content: Text(
                  'Compra confirmada ($cantidad artículo${cantidad == 1 ? '' : 's'})',
                ),
                action: SnackBarAction(label: 'OK', onPressed: () {}),
                duration: const Duration(seconds: 2),
              ),
            );
          },
          child: const Text('Confirmar'),
        ),
      ],
    );
  }
}
