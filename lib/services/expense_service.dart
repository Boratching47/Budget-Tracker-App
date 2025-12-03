import 'package:flutter/foundation.dart';

import '../models/expense.dart';
import 'hive_service.dart';
import 'firebase_service.dart';

class ExpenseService {
  ExpenseService._internal();
  static final ExpenseService instance = ExpenseService._internal();

  final HiveService _hive = HiveService();

  List<Expense> _cache = [];

  /// Return currently loaded expenses. This is synchronous because some UIs
  /// call this synchronously (see `home_screen.dart`).
  List<Expense> getExpenses() {
    if (_cache.isEmpty) _loadFromHive();
    return List.unmodifiable(_cache);
  }

  void _loadFromHive() {
    final txs = _hive.getAll();
    _cache = txs.map((t) => Expense.fromTransaction(t)).toList();
  }

  /// Add an expense. Optionally upload to Firestore when `upload` is true.
  Future<void> addExpense(Expense e, {bool upload = false}) async {
    final t = e.toTransactionModel();
    await _hive.add(t);
    _loadFromHive();
    if (upload) {
      try {
        await FirebaseService().uploadTransaction(t);
      } catch (err) {
        if (kDebugMode) print('Firebase upload failed: $err');
      }
    }
  }

  /// Update an existing expense.
  Future<void> updateExpense(Expense e, {bool upload = false}) async {
    final t = e.toTransactionModel();
    await _hive.update(t);
    _loadFromHive();
    if (upload) {
      try {
        await FirebaseService().uploadTransaction(t);
      } catch (err) {
        if (kDebugMode) print('Firebase update failed: $err');
      }
    }
  }

  /// Delete an expense by id.
  Future<void> deleteExpense(String id) async {
    await _hive.delete(id);
    _loadFromHive();
  }

  /// Clear all expenses locally.
  Future<void> clearAll() async {
    await _hive.clearAll();
    _loadFromHive();
  }
}
