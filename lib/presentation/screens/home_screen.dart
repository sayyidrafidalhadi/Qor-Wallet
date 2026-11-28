import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'transactions_screen.dart';

class QorWalletHome extends ConsumerStatefulWidget {
  const QorWalletHome({super.key});

  @override
  ConsumerState<QorWalletHome> createState() => _QorWalletHomeState();
}

class _QorWalletHomeState extends ConsumerState<QorWalletHome> {
  int _index = 0;

  final _pages = const [
    Center(child: Text('Dashboard')),
    TransactionsScreen(),
    Center(child: Text('Categories')),
    Center(child: Text('Budgets')),
    Center(child: Text('Reports')),
    Center(child: Text('Settings')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QorWallet')),
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.list), label: 'Txns'),
          NavigationDestination(icon: Icon(Icons.category), label: 'Cats'),
          NavigationDestination(icon: Icon(Icons.pie_chart), label: 'Budgets'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Reports'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
EOF