import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/service_item.dart';

/// State management keranjang dengan ChangeNotifier + notifyListeners().
class CartProvider extends ChangeNotifier {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();
  bool get isEmpty => _items.isEmpty;
  int get totalItems => _items.values.fold(0, (sum, i) => sum + i.quantity);
  int get totalPrice => _items.values.fold(0, (sum, i) => sum + i.subtotal);

  void add(ServiceItem service) {
    _items.update(
      service.id,
      (item) {
        item.quantity++;
        return item;
      },
      ifAbsent: () => CartItem(service: service),
    );
    notifyListeners();
  }

  void increment(int serviceId) {
    final item = _items[serviceId];
    if (item == null) return;
    item.quantity++;
    notifyListeners();
  }

  void decrement(int serviceId) {
    final item = _items[serviceId];
    if (item == null) return;
    if (item.quantity <= 1) {
      _items.remove(serviceId);
    } else {
      item.quantity--;
    }
    notifyListeners();
  }

  void remove(int serviceId) {
    _items.remove(serviceId);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
