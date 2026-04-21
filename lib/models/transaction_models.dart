import 'dart:convert';

class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final String category;
  final String type; // income / expense
  final DateTime date;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.type,
    required this.date,
  });

  /// 🔁 COPY WITH (untuk update/edit data)
  TransactionModel copyWith({
    String? id,
    String? title,
    double? amount,
    String? category,
    String? type,
    DateTime? date,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      type: type ?? this.type,
      date: date ?? this.date,
    );
  }

  /// 📦 TO MAP
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category,
      'type': type,
      'date': date.toIso8601String(),
    };
  }

  /// 📥 FROM MAP (lebih aman)
  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id']?.toString() ?? '',
      title: map['title'] ?? '',
      amount: (map['amount'] is int)
          ? (map['amount'] as int).toDouble()
          : (map['amount'] ?? 0).toDouble(),
      category: map['category'] ?? 'Lainnya',
      type: map['type'] ?? 'expense',
      date: DateTime.tryParse(map['date'] ?? '') ?? DateTime.now(),
    );
  }

  /// 🔄 JSON
  String toJson() => json.encode(toMap());

  factory TransactionModel.fromJson(String source) =>
      TransactionModel.fromMap(json.decode(source));

  /// 🧠 HELPER (biar gampang di UI)
  bool get isIncome => type == 'income';
  bool get isExpense => type == 'expense';
}