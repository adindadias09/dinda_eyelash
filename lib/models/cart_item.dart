import 'service_item.dart';

class CartItem {
  final ServiceItem service;
  int quantity;

  CartItem({required this.service, this.quantity = 1});

  int get subtotal => service.price * quantity;
}
