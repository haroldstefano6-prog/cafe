import 'package:flutter/material.dart';
import 'pages/pedido_page.dart';
import 'pages/menu_page.dart';
import 'pages/resumen_page.dart';

void main() {
  runApp(const CafeExpressApp());
}

class CafeExpressApp extends StatelessWidget {
  const CafeExpressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Café Express',
      theme: ThemeData(colorSchemeSeed: Colors.brown),
      home: const PrincipalPage(),
    );
  }
}

class PrincipalPage extends StatefulWidget {
  const PrincipalPage({super.key});

  @override
  State<PrincipalPage> createState() => _PrincipalPageState();
}

class _PrincipalPageState extends State<PrincipalPage> {
  int pagina = 0;
  final vistas = const [PedidoPage(), MenuPage(), ResumenPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Café Express')),
      body: vistas[pagina],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pagina,
        onTap: (indice) {
          setState(() => pagina = indice);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart), label: 'Pedido'),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu), label: 'Menú'),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long), label: 'Resumen'),
        ],
      ),
    );
  }
}
