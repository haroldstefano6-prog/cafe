class DatosCafeteria {
  DatosCafeteria._();

  static final DatosCafeteria instancia = DatosCafeteria._();

  final productos = const ['Café Americano', 'Capuchino', 'Croissant'];
  final precios = <double>[1.50, 2.50, 1.75];
  double ventas = 0;
  int pedidos = 0;

  void registrarVenta(double total) {
    ventas = double.parse((ventas + total).toStringAsFixed(2));
    pedidos++;
  }

  void reiniciarTurno() {
    ventas = 0;
    pedidos = 0;
  }

  static double? leerMonto(String texto) {
    texto = texto.trim();
    if (!RegExp(r'^\d+([.,]\d{1,2})?$').hasMatch(texto)) return null;
    final monto = double.tryParse(texto.replaceAll(',', '.'));
    return monto != null && monto.isFinite ? monto : null;
  }
}
