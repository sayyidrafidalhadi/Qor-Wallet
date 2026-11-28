import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../data/models/category.dart';
import '../data/models/transaction.dart';
import '../services/local_store.dart';

class AppRepository {
  final LocalStore _store = LocalStore();
  final _uuid = const Uuid();

  Future<List<Category>> loadCategories() async {
    final rows = await _store.read('categories');
    if (rows.isEmpty) {
      final seeds = _seedCategories();
      await saveCategories(seeds);
      return seeds;
    }
    return rows.map(Category.fromJson).toList();
  }

  Future<void> saveCategories(List<Category> items) =>
      _store.write('categories', items.map((e) => e.toJson()).toList());

  Future<List<Transaction>> loadTransactions() async {
    final rows = await _store.read('transactions');
    return rows.map(Transaction.fromJson).toList();
  }

  Future<void> saveTransactions(List<Transaction> items) =>
      _store.write('transactions', items.map((e) => e.toJson()).toList());

  String newId() => _uuid.v4();

  List<Category> _seedCategories() => [
        const Category(id: 'food', name: 'Food', icon: 0xe57a, color: '#FF7043', isDefault: true),
        const Category(id: 'transport', name: 'Transport', icon: 0xe531, color: '#42A5F5', isDefault: true),
        const Category(id: 'shopping', name: 'Shopping', icon: 0xe59c, color: '#AB47BC', isDefault: true),
        const Category(id: 'bills', name: 'Bills', icon: 0xe8b0, color: '#EF5350', isDefault: true),
        const Category(id: 'health', name: 'Health', icon: 0xe3f3, color: '#26A69A', isDefault: true),
        const Category(
          id: 'salary',
          name: 'Salary',
          icon: 0xe227,
          color: '#66BB6A',
          type: 'income',
          isDefault: true,
        ),
        const Category(id: 'other', name: 'Other', icon: 0xe5d3, color: '#78909C', isDefault: true),
      ];
}

final repositoryProvider = Provider<AppRepository>((ref) => AppRepository());

final categoriesProvider = FutureProvider<List<Category>>((ref) async {
  return ref.read(repositoryProvider).loadCategories();
});

final transactionsProvider = FutureProvider<List<Transaction>>((ref) async {
  return ref.read(repositoryProvider).loadTransactions();
});
