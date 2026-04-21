import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_finance/models/transaction_models.dart';

class LocalStorageService {
  static const String key = 'transactions';

  static Future<void> saveTransactions(List<TransactionModel> data) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = data.map((e) => e.toJson()).toList();
    prefs.setStringList(key, jsonList);
  }

  static Future<List<TransactionModel>> loadTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(key);

    if (jsonList == null) return [];

    return jsonList.map((e) => TransactionModel.fromJson(e)).toList();
  }
}