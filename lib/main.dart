import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Provider
import 'providers/transaction_provider.dart';

// Screens
import 'screens/dashboard_screen.dart';
import 'screens/add_transaction_screen.dart';
import 'screens/history_screen.dart';
import 'screens/currency_converter_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => TransactionProvider()..loadTransactions(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        /// 🎨 THEME FINTECH STYLE
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),
          scaffoldBackgroundColor: const Color(0xFFF5F7FA),

          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            foregroundColor: Colors.black,
          ),
        ),

        /// 🧭 INITIAL PAGE
        initialRoute: '/',

        /// 🗺️ ROUTES (BIAR RAPI & SCALABLE)
        routes: {
          '/': (context) => DashboardScreen(),
          '/add': (context) => AddTransactionScreen(),
          '/history': (context) => HistoryScreen(),
          '/currency': (context) => CurrencyScreen(),
        },
      ),
    );
  }
}