import 'package:flutter/material.dart';

class TarjetaDato extends StatelessWidget {
  final String titulo;
  final String valor;

  const TarjetaDato({super.key, required this.titulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$titulo: $valor',
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }
}
