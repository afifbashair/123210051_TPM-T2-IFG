import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_finance/providers/transaction_provider.dart';
import 'package:smart_finance/utils/formatter.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = Provider.of<TransactionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// 👋 HEADER
              const Text(
                "Smart Finance",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              /// 💳 CARD SALDO
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.blueAccent],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Total Saldo",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      Formatter.rupiah(data.balance),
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

              /// 📊 INCOME & EXPENSE
              Row(
                children: [
                  Expanded(
                    child: _miniCard(
                      title: "Pemasukan",
                      value: data.totalIncome,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _miniCard(
                      title: "Pengeluaran",
                      value: data.totalExpense,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// ⚙️ MENU
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _menuButton(
                    context,
                    icon: Icons.add,
                    label: "Tambah",
                    route: '/add',
                  ),
                  _menuButton(
                    context,
                    icon: Icons.history,
                    label: "Riwayat",
                    route: '/history',
                  ),
                  _menuButton(
                    context,
                    icon: Icons.currency_exchange,
                    label: "Kurs",
                    route: '/currency',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🔹 CARD KECIL
  Widget _miniCard({
    required String title,
    required double value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        children: [
          Text(title),
          const SizedBox(height: 8),
          Text(
            "Rp $value",
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 MENU BUTTON
  Widget _menuButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String route,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => Navigator.pushNamed(context, route),
          child: CircleAvatar(
            radius: 28,
            backgroundColor: Colors.blue,
            child: Icon(icon, color: Colors.white),
          ),
        ),
        const SizedBox(height: 6),
        Text(label),
      ],
    );
  }
}