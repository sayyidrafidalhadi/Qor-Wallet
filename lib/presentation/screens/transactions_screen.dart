import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../data/models/transaction.dart';
import '../../data/repositories/app_repository.dart';

class TransactionsScreen extends ConsumerWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(transactionsProvider);
    return Scaffold(
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('No transactions yet'));
          }
          final sorted = [...items]..sort((a, b) => b.date.compareTo(a.date));
          return ListView.builder(
            itemCount: sorted.length,
            itemBuilder: (_, i) {
              final t = sorted[i];
              return ListTile(
                title: Text(t.note ?? t.type),
                subtitle: Text(DateFormat.yMMMd().format(t.date)),
                trailing: Text(
                  '${t.type == 'income' ? '+' : '-'}${t.amount.toStringAsFixed(2)}',
                  style: TextStyle(color: t.type == 'income' ? Colors.green : Colors.red),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _add(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final repo = ref.read(repositoryProvider);
    final t = Transaction(
      id: repo.newId(),
      amount: 10.0,
      type: 'expense',
      categoryId: 'food',
      note: 'Sample',
      date: DateTime.now(),
    );
    final current = await ref.read(transactionsProvider.future);
    await repo.saveTransactions([...current, t]);
    ref.invalidate(transactionsProvider);
  }
}
EOF