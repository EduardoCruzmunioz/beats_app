# beats_app

Aplicación Flutter de catálogo de auriculares Beats con gestión de estado mediante `Provider`, desarrollada para la práctica de componentes (2DAM - Programación Móvil con Flutter, UD03).

## Widget principal implementado

**Diálogos y notificaciones (`AlertDialog` + `SnackBar`)** conectados al estado de la bolsa en `ProductosProvider`:

- **`ProductosProvider`** (`lib/src/provider/productos.provider.dart`): gestiona la lista `bolsa`, los getters `cantidadEnBolsa` y `totalBolsa`, y los métodos `agregarABolsa`, `quitarEnIndice` y `vaciarBolsa` notificando cambios con `notifyListeners()`.
- **Botón `Add to bag`** (`lib/src/widget/cards_view_widget.dart`): añade el producto seleccionado a la bolsa y actualiza de inmediato el contador del icono de bolsa en `CustomAppBar` (`lib/src/widget/custom_appbar_widget.dart`).
- **`AlertDialog` reactivo** (`mostrarDialogoCompra` y `_DialogoCompra` en `lib/src/widget/feedback_compra.dart`): se abre desde el botón `Buy` (`lib/src/pages/home_page.dart`) o desde el icono de la bolsa en `CustomAppBar`:
  - Si la bolsa está vacía, muestra el aviso **`Bolsa vacía`** con el botón `Aceptar`.
  - Si contiene artículos, muestra un listado desplazable (`SingleChildScrollView`) con un `IconButton` de papelera junto a cada producto para quitarlo (`quitarEnIndice`), recalculando el `Total` al instante (y cambiando a `Bolsa vacía` si se elimina el último artículo).
- **`SnackBar` de confirmación**: al pulsar `Confirmar` en el diálogo, vacía la bolsa, cierra el diálogo y muestra un `SnackBar` con el resumen de artículos comprados y `SnackBarAction(label: 'OK', ...)`.

## Flujo de interacción

```mermaid
flowchart LR
    A["CardsView ('Add to bag')"] -->|"agregarABolsa()"| B["ProductosProvider (actualiza badge)"]
    B -->|"Pulsa 'Buy' o icono bolsa"| C["AlertDialog (_DialogoCompra)"]
    C -->|"Quitar articulo"| B
    C -->|"Pulsa 'Confirmar'"| D["Vacia bolsa y muestra SnackBar"]
```

## Estructura del proyecto

- `lib/main.dart`: configuración de `MultiProvider` y ruta inicial `home`.
- `lib/src/pages/home_page.dart`: pantalla principal con `FondoCircular`, `CustomAppBar`, `CardsView` y `BuyButton`.
- `lib/src/models/producto_models.dart`: modelo `ProductoModel`.
- `lib/src/provider/productos.provider.dart`: catálogo de auriculares y gestión de la bolsa de compra.
- `lib/src/widget/cards_view_widget.dart`: carrusel `PageView` de tarjetas con botón `Add to bag`.
- `lib/src/widget/custom_appbar_widget.dart`: barra superior con contador dinámico de artículos en la bolsa.
- `lib/src/widget/feedback_compra.dart`: `AlertDialog` de resumen/edición de bolsa y `SnackBar` de confirmación.
- `lib/src/widget/fondo_circular_widget.dart`: fondo decorativo circular.
- `test/feedback_compra_test.dart`: 4 pruebas de widgets (contador al añadir, diálogo de bolsa vacía, confirmación con `SnackBar` y eliminación individual de productos).

## Dependencias

- `flutter`
- `cupertino_icons`
- `font_awesome_flutter`
- `provider`

## Ejecución y pruebas

```bash
flutter pub get
flutter run
flutter analyze
flutter test
```
