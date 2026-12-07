import 'package:flutter/material.dart';
import '../models/datos_cafeteria.dart';
import '../widgets/campo_numerico.dart';
import '../widgets/tarjeta_dato.dart';

class PedidoPage extends StatefulWidget {
  const PedidoPage({super.key});

  @override
  State<PedidoPage> createState() => _PedidoPageState();
}

class _PedidoPageState extends State<PedidoPage> {
  final datos = DatosCafeteria.instancia;
  final cantidades = List.generate(3, (_) => TextEditingController());
  final pago = TextEditingController();
  double total = 0;
  double vuelto = 0;
  String mensaje = '';

  void avisar(String texto) {
    setState(() {
      mensaje = texto;
      total = 0;
      vuelto = 0;
    });
  }

  void cobrar() {
    double importe = 0;

    for (int i = 0; i < cantidades.length; i++) {
      final texto = cantidades[i].text.trim();
      final cantidad = int.tryParse(texto);

      if (!RegExp(r'^\d+$').hasMatch(texto) || cantidad == null) {
        avisar('Ingrese cantidades enteras válidas. Use 0 si no desea un producto.');
        return;
      }
      importe += cantidad * datos.precios[i];
    }

    if (!importe.isFinite || importe <= 0) {
      avisar('Ingrese un pedido con un total válido y mayor a cero.');
      return;
    }
    importe = double.parse(importe.toStringAsFixed(2));

    final pagado = DatosCafeteria.leerMonto(pago.text);
    if (pagado == null) {
      avisar('Ingrese un monto pagado válido.');
      return;
    }
    if (pagado < importe) {
      avisar('Pago insuficiente. Total: \$${importe.toStringAsFixed(2)}');
      return;
    }

    setState(() {
      total = importe;
      vuelto = pagado - importe;
      datos.registrarVenta(total);
      mensaje = 'Venta registrada correctamente.';
      for (final campo in cantidades) {
        campo.clear();
      }
      pago.clear();
    });
  }

  @override
  void dispose() {
    for (final campo in cantidades) {
      campo.dispose();
    }
    pago.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Nuevo pedido', style: TextStyle(fontSize: 24)),
        const Text('Ingrese 0 para los productos que no desea.'),
        for (int i = 0; i < datos.productos.length; i++)
          CampoNumerico(
            etiqueta: '${datos.productos[i]} (\$${datos.precios[i].toStringAsFixed(2)})',
            controlador: cantidades[i],
          ),
        CampoNumerico(etiqueta: 'Monto pagado', controlador: pago, decimal: true),
        ElevatedButton(onPressed: cobrar, child: const Text('Calcular y cobrar')),
        TarjetaDato(titulo: 'Total', valor: '\$${total.toStringAsFixed(2)}'),
        TarjetaDato(titulo: 'Vuelto', valor: '\$${vuelto.toStringAsFixed(2)}'),
        Text(mensaje),
      ],
    );
  }
}
