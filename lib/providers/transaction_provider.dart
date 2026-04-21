import 'package:flutter/material.dart';
import 'package:smart_finance/models/transaction_models.dart';
import 'package:smart_finance/services/local_storage_service.dart';

class TransactionProvider with ChangeNotifier {
  List<TransactionModel> _transactions = [];

  /// 🔒 Getter (read-only)
  List<TransactionModel> get transactions =>
      List.unmodifiable(_transactions);

  /// 💰 TOTAL
  double get totalIncome => _transactions
      .where((t) => t.type == 'income')
      .fold(0, (sum, item) => sum + item.amount);

  double get totalExpense => _transactions
      .where((t) => t.type == 'expense')
      .fold(0, (sum, item) => sum + item.amount);

  double get balance => totalIncome - totalExpense;

  /// ➕ ADD
  Future<void> addTransaction(TransactionModel transaction) async {
    _transactions.insert(0, transaction); // terbaru di atas
    await _save();
  }

  /// ❌ DELETE (BONUS A+)
  Future<void> deleteTransaction(String id) async {
    _transactions.removeWhere((t) => t.id == id);
    await _save();
  }

  /// ✏️ UPDATE (OPSIONAL)
  Future<void> updateTransaction(TransactionModel updated) async {
    final index =
        _transactions.indexWhere((t) => t.id == updated.id);

    if (index != -1) {
      _transactions[index] = updated;
      await _save();
    }
  }

  /// 📥 LOAD
  Future<void> loadTransactions() async {
    _transactions = await LocalStorageService.loadTransactions();

    /// sort terbaru di atas
    _transactions.sort((a, b) => b.date.compareTo(a.date));

    notifyListeners();
  }

  /// 💾 SAVE (centralized)
  Future<void> _save() async {
    await LocalStorageService.saveTransactions(_transactions);
    notifyListeners();
  }
}