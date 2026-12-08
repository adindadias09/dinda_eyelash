import 'package:flutter/foundation.dart';

import '../models/transaction_record.dart';
import '../services/database_helper.dart';

class TransactionProvider extends ChangeNotifier {
  final DatabaseHelper _db = DatabaseHelper.instance;

  List<TransactionRecord> _records = [];
  bool _loading = false;

  List<TransactionRecord> get records => _records;
  bool get loading => _loading;

  Future<void> load(String userId) async {
    _loading = true;
    notifyListeners();
    try {
      _records = await _db.getByUser(userId);
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> add(TransactionRecord record) async {
    await _db.insert(record);
    await load(record.userId);
  }

  void clear() {
    _records = [];
    notifyListeners();
  }
}
