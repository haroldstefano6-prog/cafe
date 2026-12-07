import 'package:flutter/material.dart';
import '../models/datos_cafeteria.dart';
import '../widgets/campo_numerico.dart';
import '../widgets/tarjeta_dato.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final datos = DatosCafeteria.instancia;
  final campos = List.generate(3, (_) => TextEditingController());
  String mensaje = '';

  void guardarPrecio(int indice) {
    final precio = DatosCafeteria.leerMonto(campos[indice].text);
    if (precio == null || precio <= 0) {
      setState(() => mensaje = 'Ingrese un precio válido mayor a cero.');
      return;
    }

    setState(() {
      datos.precios[indice] = precio;
      campos[indice].clear();
      mensaje = 'Precio de ${datos.productos[indice]} actualizado.';
    });
  }

  @override
  void dispose() {
    for (final campo in campos) {
      campo.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Menú de productos', style: TextStyle(fontSize: 24)),
        for (int i = 0; i < datos.productos.length; i++) ...[
          TarjetaDato(
            titulo: datos.productos[i],
            valor: '\$${datos.precios[i].toStringAsFixed(2)}',
          ),
          CampoNumerico(etiqueta: 'Nuevo precio', controlador: campos[i], decimal: true),
          ElevatedButton(
            onPressed: () => guardarPrecio(i),
            child: const Text('Guardar precio'),
          ),
        ],
        Text(mensaje),
      ],
    );
  }
}
