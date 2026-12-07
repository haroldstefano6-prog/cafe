import 'package:flutter/material.dart';
import '../models/datos_cafeteria.dart';
import '../widgets/tarjeta_dato.dart';

class ResumenPage extends StatefulWidget {
  const ResumenPage({super.key});

  @override
  State<ResumenPage> createState() => _ResumenPageState();
}

class _ResumenPageState extends State<ResumenPage> {
  final datos = DatosCafeteria.instancia;
  String mensaje = '';

  void reiniciar() {
    setState(() {
      datos.reiniciarTurno();
      mensaje = 'Turno reiniciado correctamente.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Resumen del turno', style: TextStyle(fontSize: 24)),
        TarjetaDato(titulo: 'Ventas acumuladas', valor: '\$${datos.ventas.toStringAsFixed(2)}'),
        TarjetaDato(titulo: 'Pedidos realizados', valor: datos.pedidos.toString()),
        ElevatedButton(onPressed: reiniciar, child: const Text('Reiniciar turno')),
        Text(mensaje),
      ],
    );
  }
}
