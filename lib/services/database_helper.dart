import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/transaction_record.dart';

/// Penyimpanan riwayat transaksi persisten menggunakan SQLite (sqflite).
class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  Database? _db;

  Future<Database> get database async => _db ??= await _open();

  Future<Database> _open() async {
    final path = p.join(await getDatabasesPath(), 'dinda_eyelash.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE transactions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            code TEXT NOT NULL,
            user_id TEXT NOT NULL,
            created_at TEXT NOT NULL,
            customer_name TEXT NOT NULL,
            phone TEXT NOT NULL,
            schedule TEXT NOT NULL,
            note TEXT,
            payment_method TEXT NOT NULL,
            total INTEGER NOT NULL,
            status TEXT NOT NULL,
            items TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insert(TransactionRecord record) async {
    final db = await database;
    return db.insert('transactions', record.toMap());
  }

  Future<List<TransactionRecord>> getByUser(String userId) async {
    final db = await database;
    final rows = await db.query(
      'transactions',
      where: 'user_id = ?',
      whereArgs: [userId],
      orderBy: 'created_at DESC',
    );
    return rows.map(TransactionRecord.fromMap).toList();
  }
}
