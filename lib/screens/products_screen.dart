import 'package:flutter/material.dart';
import 'package:flutter_store/widgets/product_card.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  static const Color _primaryColor = Color(0xFF3D5AFE);

  @override
  Widget build(BuildContext context) {
    // Lista de produtos
    final products = [
      {
        'name': 'Notebook',
        'description': 'Notebook 15" com processador Intel i7',
        'price': 3500.00,
        'icon': Icons.laptop,
      },
      {
        'name': 'Mouse',
        'description': 'Mouse sem fio com bateria de longa duração',
        'price': 85.00,
        'icon': Icons.mouse,
      },
      {
        'name': 'Teclado',
        'description': 'Teclado RGB com switch mecânico',
        'price': 450.00,
        'icon': Icons.keyboard,
      },
      {
        'name': 'Monitor',
        'description': 'Monitor Full HD com painel IPS',
        'price': 1200.00,
        'icon': Icons.monitor,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Loja Online',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: _primaryColor,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {},
            tooltip: 'Carrinho',
          ),
          IconButton(
            icon: const Icon(Icons.exit_to_app, color: Colors.white),
            onPressed: () {
              // Retorna à tela de login
              Navigator.pop(context);
            },
            tooltip: 'Sair',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.7,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              name: product['name'] as String,
              description: product['description'] as String,
              price: product['price'] as double,
              icon: product['icon'] as IconData,
            );
          },
        ),
      ),
    );
  }
}
