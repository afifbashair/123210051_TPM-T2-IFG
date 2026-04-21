import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:smart_finance/providers/transaction_provider.dart';
import 'package:smart_finance/models/transaction_models.dart';
import 'package:intl/intl.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final amountController = TextEditingController();

  String type = 'income';

  final List<String> categories = [
    "Makan",
    "Transportasi",
    "Hiburan",
    "Belanja",
    "Lainnya"
  ];

  String selectedCategory = "Makan";
  DateTime selectedDate = DateTime.now();

  bool isLoading = false;

  Future<void> save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final data = TransactionModel(
      id: DateTime.now().toString(),
      title: titleController.text.trim(),
      amount: double.parse(amountController.text),
      category: selectedCategory,
      type: type,
      date: selectedDate,
    );

    await Provider.of<TransactionProvider>(context, listen: false)
        .addTransaction(data);

    setState(() => isLoading = false);

    Navigator.pop(context);
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Transaksi")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [

                /// 📝 JUDUL
                TextFormField(
                  controller: titleController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: "Judul Transaksi",
                    prefixIcon: const Icon(Icons.title),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty
                          ? "Judul wajib diisi"
                          : null,
                ),

                const SizedBox(height: 16),

                /// 💰 NOMINAL
                TextFormField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly
                  ],
                  decoration: InputDecoration(
                    labelText: "Nominal",
                    prefixText: "Rp ",
                    prefixIcon: const Icon(Icons.attach_money),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Nominal wajib diisi";
                    }
                    final amount = double.tryParse(value);
                    if (amount == null || amount <= 0) {
                      return "Nominal tidak valid";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                /// 🏷️ KATEGORI
                DropdownButtonFormField<String>(
                  value: selectedCategory,
                  items: categories
                      .map((cat) => DropdownMenuItem(
                            value: cat,
                            child: Text(cat),
                          ))
                      .toList(),
                  onChanged: (val) =>
                      setState(() => selectedCategory = val!),
                  decoration: InputDecoration(
                    labelText: "Kategori",
                    prefixIcon: const Icon(Icons.category),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// 📅 DATE PICKER
                InkWell(
                  onTap: pickDate,
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: "Tanggal",
                      prefixIcon: const Icon(Icons.calendar_today),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      DateFormat('dd MMM yyyy').format(selectedDate),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// 🔁 TIPE (SEGMENT STYLE)
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Text("Pemasukan"),
                        selected: type == 'income',
                        selectedColor: Colors.green,
                        onSelected: (_) =>
                            setState(() => type = 'income'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ChoiceChip(
                        label: const Text("Pengeluaran"),
                        selected: type == 'expense',
                        selectedColor: Colors.red,
                        onSelected: (_) =>
                            setState(() => type = 'expense'),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// 💾 BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : save,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : const Text(
                            "Simpan Transaksi",
                            style: TextStyle(fontSize: 16),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}