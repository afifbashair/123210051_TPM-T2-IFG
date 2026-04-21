import 'package:flutter/material.dart';
import 'package:smart_finance/services/currency_service.dart';
import 'package:smart_finance/utils/formatter.dart';

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  final TextEditingController controller = TextEditingController();

  double usd = 0;
  double eur = 0;
  double jpy = 0;

  bool isLoading = false;

  Future<void> convert() async {
    final amount = double.tryParse(controller.text);

    if (amount == null || amount <= 0) {
      _showMessage("Masukkan nominal yang valid");
      return;
    }

    setState(() => isLoading = true);

    try {
      final data = await CurrencyService.getRates();
      final rates = data['rates'];

      setState(() {
        usd = amount * rates['USD'];
        eur = amount * rates['EUR'];
        jpy = amount * rates['JPY'];
      });
    } catch (e) {
      _showMessage("Gagal mengambil data kurs");
    }

    setState(() => isLoading = false);
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Currency Converter"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// 💰 INPUT
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan Rupiah",
                prefixText: "Rp ",
                prefixIcon: const Icon(Icons.attach_money),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// 🔄 BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : convert,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Convert"),
              ),
            ),

            const SizedBox(height: 20),

            /// 📊 RESULT CARD
            _resultCard("USD", usd),
            _resultCard("EUR", eur),
            _resultCard("JPY", jpy),
          ],
        ),
      ),
    );
  }

  /// 🔹 RESULT CARD
  Widget _resultCard(String label, double value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4)
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(
            value == 0 ? "-" : value.toStringAsFixed(2),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}