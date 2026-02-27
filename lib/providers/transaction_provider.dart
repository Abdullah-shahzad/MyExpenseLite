import 'package:flutter/foundation.dart' hide Category;
import '../models/transaction_model.dart';
import '../services/database_service.dart';

class TransactionProvider extends ChangeNotifier {
  final DatabaseService _dbService;
  List<TransactionModel> _transactions = [];
  String _searchQuery = '';
  TransactionType? _filterType;
  Category? _filterCategory;

  TransactionProvider(this._dbService);

  // Getters
  List<TransactionModel> get transactions => _transactions;
  String get searchQuery => _searchQuery;
  TransactionType? get filterType => _filterType;
  Category? get filterCategory => _filterCategory;

  List<TransactionModel> get filteredTransactions {
    List<TransactionModel> result = List.from(_transactions);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      result = result
          .where((t) =>
              t.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    // Apply type filter
    if (_filterType != null) {
      result = result.where((t) => t.type == _filterType).toList();
    }

    // Apply category filter
    if (_filterCategory != null) {
      result = result.where((t) => t.category == _filterCategory).toList();
    }

    // Sort by date descending
    result.sort((a, b) => b.date.compareTo(a.date));
    return result;
  }

  // Summary getters
  double get totalIncome => _transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => _transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  // Load transactions from database
  Future<void> loadTransactions() async {
    _transactions = _dbService.getAllTransactions();
    notifyListeners();
  }

  // CRUD Operations
  Future<void> addTransaction(TransactionModel transaction) async {
    await _dbService.addTransaction(transaction);
    _transactions.add(transaction);
    notifyListeners();
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    await _dbService.updateTransaction(transaction);
    final index = _transactions.indexWhere((t) => t.id == transaction.id);
    if (index != -1) {
      _transactions[index] = transaction;
    }
    notifyListeners();
  }

  Future<void> deleteTransaction(String id) async {
    await _dbService.deleteTransaction(id);
    _transactions.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  // Filter operations
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilterType(TransactionType? type) {
    _filterType = type;
    notifyListeners();
  }

  void setFilterCategory(Category? category) {
    _filterCategory = category;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _filterType = null;
    _filterCategory = null;
    notifyListeners();
  }
}
