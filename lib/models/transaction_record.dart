import 'dart:convert';

/// Satu baris item di dalam transaksi.
class BookingItem {
  final String name;
  final int price;
  final int quantity;

  const BookingItem({
    required this.name,
    required this.price,
    required this.quantity,
  });

  int get subtotal => price * quantity;

  factory BookingItem.fromJson(Map<String, dynamic> json) => BookingItem(
        name: json['name'] as String,
        price: (json['price'] as num).toInt(),
        quantity: (json['quantity'] as num).toInt(),
      );

  Map<String, dynamic> toJson() =>
      {'name': name, 'price': price, 'quantity': quantity};
}

/// Transaksi / booking yang tersimpan permanen di SQLite.
class TransactionRecord {
  final int? id;
  final String code;
  final String userId;
  final DateTime createdAt;
  final String customerName;
  final String phone;
  final DateTime schedule;
  final String note;
  final String paymentMethod;
  final int total;
  final String status;
  final List<BookingItem> items;

  const TransactionRecord({
    this.id,
    required this.code,
    required this.userId,
    required this.createdAt,
    required this.customerName,
    required this.phone,
    required this.schedule,
    required this.note,
    required this.paymentMethod,
    required this.total,
    required this.status,
    required this.items,
  });

  Map<String, Object?> toMap() => {
        'code': code,
        'user_id': userId,
        'created_at': createdAt.toIso8601String(),
        'customer_name': customerName,
        'phone': phone,
        'schedule': schedule.toIso8601String(),
        'note': note,
        'payment_method': paymentMethod,
        'total': total,
        'status': status,
        'items': jsonEncode(items.map((e) => e.toJson()).toList()),
      };

  factory TransactionRecord.fromMap(Map<String, Object?> map) {
    final rawItems = jsonDecode(map['items'] as String) as List<dynamic>;
    return TransactionRecord(
      id: map['id'] as int?,
      code: map['code'] as String,
      userId: map['user_id'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
      customerName: map['customer_name'] as String,
      phone: map['phone'] as String,
      schedule: DateTime.parse(map['schedule'] as String),
      note: (map['note'] as String?) ?? '',
      paymentMethod: map['payment_method'] as String,
      total: map['total'] as int,
      status: map['status'] as String,
      items: rawItems
          .map((e) => BookingItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
