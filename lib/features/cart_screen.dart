import 'package:flutter/material.dart';
import '../../cart.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final Cart _cart = Cart();

  final List<Map<String, String>> _products = [
    {'id': '1', 'name': 'Смартфон', 'price': '12000 грн'},
    {'id': '2', 'name': 'Навушники', 'price': '2500 грн'},
    {'id': '3', 'name': 'Клавіатура', 'price': '1800 грн'},
    {'id': '4', 'name': 'Миша', 'price': '900 грн'},
  ];

  void _addProduct(String id) {
    setState(() {
      _cart.add(id);
    });
  }

  void _removeProduct(String id) {
    setState(() {
      _cart.remove(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = _cart.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Кошик'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Center(
              child: Text(
                'Товарів: ${_cart.count}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Каталог товарів',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          for (final product in _products)
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.shopping_bag_outlined),
                ),
                title: Text(product['name']!),
                subtitle: Text(product['price']!),
                trailing: IconButton(
                  tooltip: 'Додати до кошика',
                  icon: const Icon(Icons.add_shopping_cart),
                  onPressed: () => _addProduct(product['id']!),
                ),
              ),
            ),
          const SizedBox(height: 24),
          const Text(
            'Мій кошик',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (items.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: Text('Кошик поки порожній'),
                ),
              ),
            )
          else
            for (final entry in items.entries)
              Card(
                child: ListTile(
                  title: Text(
                    _products.firstWhere(
                      (product) => product['id'] == entry.key,
                    )['name']!,
                  ),
                  subtitle: Text('Кількість: ${entry.value}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Додати ще',
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () => _addProduct(entry.key),
                      ),
                      IconButton(
                        tooltip: 'Видалити товар',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _removeProduct(entry.key),
                      ),
                    ],
                  ),
                ),
              ),
          if (items.isNotEmpty)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  setState(() {
                    for (final id in items.keys.toList()) {
                      _cart.remove(id);
                    }
                  });
                },
                icon: const Icon(Icons.delete_sweep),
                label: const Text('Очистити кошик'),
              ),
            ),
        ],
      ),
    );
  }
}
