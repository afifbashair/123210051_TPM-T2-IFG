import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import '../utils/formatter.dart';
import 'detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<TransactionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Transaksi"),
      ),
      body: data.transactions.isEmpty
          ? const Center(
              child: Text(
                "Belum ada transaksi",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: data.transactions.length,
              itemBuilder: (context, index) {
                final t = data.transactions[index];
                final isIncome = t.type == 'income';

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),

                    /// 🏷️ ICON KATEGORI
                    leading: CircleAvatar(
                      backgroundColor:
                          isIncome ? Colors.green : Colors.red,
                      child: Icon(
                        _getCategoryIcon(t.category),
                        color: Colors.white,
                      ),
                    ),

                    /// 📝 TITLE
                    title: Text(
                      t.title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold),
                    ),

                    /// 💰 SUBTITLE
                    subtitle: Text(
                      "${t.category} • ${Formatter.rupiah(t.amount)}",
                    ),

                    /// ➡️ ARROW
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),

                    /// 👉 TAP
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DetailScreen(transaction: t),
                        ),
                      );
                    },
                  ),
                );
              },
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