import 'package:hive_flutter/hive_flutter.dart';
import '../models/transaction_model.dart';

class DatabaseService {
  static const String _boxName = 'transactions';
  late Box<TransactionModel> _box;

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TransactionModelAdapter());
    Hive.registerAdapter(TransactionTypeAdapter());
    Hive.registerAdapter(CategoryAdapter());
    _box = await Hive.openBox<TransactionModel>(_boxName);
  }

  List<TransactionModel> getAllTransactions() {
    return _box.values.toList();
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    await _box.put(transaction.id, transaction);
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    await _box.put(transaction.id, transaction);
  }

  Future<void> deleteTransaction(String id) async {
    await _box.delete(id);
  }
}
