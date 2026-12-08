import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../screens/cart_screen.dart';

/// Ikon keranjang dengan badge jumlah item.
class CartBadge extends StatelessWidget {
  const CartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CartProvider>().totalItems;
    return IconButton(
      tooltip: 'Keranjang',
      onPressed: () => Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const CartScreen())),
      icon: Badge(
        label: Text('$count'),
        isLabelVisible: count > 0,
        child: const Icon(Icons.shopping_bag_outlined),
      ),
    );
  }
}
