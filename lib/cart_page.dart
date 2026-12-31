import 'package:material_ui/material_ui.dart';

import 'product.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key, required this.cart, required this.products});

  final Map<int, int> cart;
  final List<Product> products;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: Center(child: Text('Different products: ${widget.cart.length}')),
    );
  }
}
