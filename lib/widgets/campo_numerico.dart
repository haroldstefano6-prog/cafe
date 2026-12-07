import 'package:flutter/material.dart';

class CampoNumerico extends StatelessWidget {
  final String etiqueta;
  final TextEditingController controlador;
  final bool decimal;

  const CampoNumerico({
    super.key,
    required this.etiqueta,
    required this.controlador,
    this.decimal = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controlador,
      keyboardType: TextInputType.numberWithOptions(decimal: decimal),
      decoration: InputDecoration(labelText: etiqueta),
    );
  }
}
