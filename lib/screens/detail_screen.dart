import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:smart_finance/models/transaction_models.dart';
import 'package:smart_finance/utils/formatter.dart';

class DetailScreen extends StatelessWidget {
  final TransactionModel transaction;

  const DetailScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.type == 'income';

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Transaksi"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 💳 CARD UTAMA
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isIncome
                      ? [Colors.green, Colors.greenAccent]
                      : [Colors.red, Colors.redAccent],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(
                    _getCategoryIcon(transaction.category),
                    size: 40,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 10),

                  Text(
                    transaction.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    Formatter.rupiah(transaction.amount),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 📋 DETAIL INFO
            _detailItem("Kategori", transaction.category),
            _detailItem(
              "Jenis",
              isIncome ? "Pemasukan" : "Pengeluaran",
            ),
            _detailItem(
              "Tanggal",
              DateFormat('dd MMM yyyy, HH:mm')
                  .format(transaction.date),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 ITEM DETAIL
  Widget _detailItem(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  /// 🔹 ICON KATEGORI
  IconData _getCategoryIcon(String category) {
    switch (category) {
      case "Makan":
        return Icons.fastfood;
      case "Transportasi":
        return Icons.directions_car;
      case "Hiburan":
        return Icons.movie;
      case "Belanja":
        return Icons.shopping_cart;
      default:
        return Icons.category;
    }
  }
}