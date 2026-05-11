import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const FinanceTrackerApp());
}

class FinanceTrackerApp extends StatefulWidget {
  const FinanceTrackerApp({super.key});

  @override
  State<FinanceTrackerApp> createState() => _FinanceTrackerAppState();
}

class _FinanceTrackerAppState extends State<FinanceTrackerApp> {
  final List<Map<String, dynamic>> transactions = [
    {
      'title': 'Makan Siang',
      'type': 'Pengeluaran',
      'amount': 25000,
      'date': '10 Mei 2026',
      'category': 'Makan',
      'icon': Icons.restaurant,
      'color': Colors.red,
    },
    {
      'title': 'Gaji Bulanan',
      'type': 'Pemasukan',
      'amount': 2500000,
      'date': '10 Mei 2026',
      'category': 'Gaji',
      'icon': Icons.account_balance_wallet,
      'color': Colors.green,
    },
  ];

  void addTransaction(Map<String, dynamic> transaction) {
    setState(() {
      transactions.add(transaction);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DompetKu',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF7F9F8),
      ),
      home: HomeScreen(
        transactions: transactions,
        onAddTransaction: addTransaction,
      ),
    );
  }
}
