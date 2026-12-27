import 'package:clase_07/models/producto.dart';
import 'package:clase_07/ui/atoms/atoms.dart';
import 'package:clase_07/ui/templates/templates.dart';
import 'package:material_ui/material_ui.dart';

class DetallePage extends StatefulWidget {
  const DetallePage({
    super.key,
    required this.producto,
    required this.esFavorito,
    required this.onFavorito,
  });
  final Producto producto;
  final bool esFavorito;
  final VoidCallback onFavorito;

  @override
  State<DetallePage> createState() => _DetallePageState();
}

class _DetallePageState extends State<DetallePage> {
  late bool _esFavorito = widget.esFavorito;

  void _alternar() {
    setState(() => _esFavorito = !_esFavorito);
    widget.onFavorito();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.producto;

    return PlantillaCatalogo(
      titulo: p.nombre,
      cuerpo: ListView(
        children: [
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FotoProducto(icono: p.icono),
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          PrecioProducto(precio: p.precio),
                          SizedBox(width: 8),
                          if (p.enOferta) Insignia(texto: 'Oferta'),
                          Spacer(),
                          BotonFavorito(
                            esFavorito: _esFavorito, 
                            onPressed: _alternar
                          )
                        ],
                      ),
                      SizedBox(height: 12,),
                      Text(
                        p.descripcion,
                        style: Theme.of(context).textTheme.bodyLarge
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context, true),
            icon: Icon(Icons.add_shopping_cart),
            label: Text('Agregar al carrito'),
          ),
        ],
      ),
    );
  }
}
