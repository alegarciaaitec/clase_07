import 'package:clase_07/datos/productos_demo.dart';
import 'package:clase_07/models/producto.dart';
import 'package:clase_07/ui/molecules/molecules.dart';
import 'package:clase_07/ui/organisms/organisms.dart';
import 'package:clase_07/ui/pages/pages.dart';
import 'package:clase_07/ui/templates/templates.dart';
import 'package:material_ui/material_ui.dart';

class CatalogoPage extends StatefulWidget {
  const CatalogoPage({super.key, this.cuadricula = false});

  final bool cuadricula;

  @override
  State<CatalogoPage> createState() => _CatalogoPageState();
}

class _CatalogoPageState extends State<CatalogoPage> {
  late bool _cuadricula = widget.cuadricula;
  final List<Producto> _productos = [...productosDemo];
  final Set<int> _favoritos = {};
  String _busqueda = '';

  List<Producto> get _visibles {
    final q = _busqueda.trim().toLowerCase();
    if (q.isEmpty) return _productos;
    return _productos.where((p) => p.nombre.toLowerCase().contains(q)).toList();
  }

  void _alternarFavorito(Producto p) {
    setState(() {
      if (!_favoritos.remove(p.id)) _favoritos.add(p.id);
    });
  }

  void _avisarAgregado(Producto p) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('${p.nombre} agregado')));
  }

  Future<void> _abrirDetalle(Producto p) async {
    final agregado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DetallePage(
          producto: p,
          esFavorito: _favoritos.contains(p.id),
          onFavorito: () => _alternarFavorito(p),
        ),
      ),
    );

    if (!mounted) return;
    if (agregado == true) _avisarAgregado(p);
  }

  Future<void> _abrirFormulario() async {
    final nuevo = await Navigator.push<Producto>(
      context,
      MaterialPageRoute(
        builder: (_) => FormularioPage(siguienteId: _productos.length + 1),
      ),
    );
    if (!mounted || nuevo == null) return;
    setState(() => _productos.add(nuevo));
  }

  @override
  Widget build(BuildContext context) {
    final visibles = _visibles;

    return PlantillaCatalogo(
      titulo: 'Catalogo',
      acciones: [
        Center(child: Text('Favoritos: ${_favoritos.length}')),
        IconButton(
          onPressed: () => setState(() => _cuadricula = !_cuadricula),
          icon: Icon(_cuadricula ? Icons.view_list : Icons.grid_view),
        ),
        IconButton(
          onPressed: _abrirFormulario,
          icon: Icon(Icons.add),
        ),
      ],
      cuerpo: Column(
        children: [
          BarraBusqueda(onChanged: (t) => setState(() => _busqueda = t)),
          const SizedBox(height: 12),
          Expanded(
            child: visibles.isEmpty
                ? Center(child: Text('Sin resultados'))
                : _cuadricula
                ? CuadriculaProductos(
                    productos: visibles,
                    favoritos: _favoritos,
                    onFavorito: _alternarFavorito,
                    onAgregar: _avisarAgregado,
                    onAbrir: _abrirDetalle,
                  )
                : ListaProductos(
                    productos: visibles,
                    favoritos: _favoritos,
                    onFavorito: _alternarFavorito,
                    onAgregar: _avisarAgregado,
                    onAbrir: _abrirDetalle,
                  ),
          ),
        ],
      ),
    );
  }
}
