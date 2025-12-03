import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

import 'package:budget_tracker/services/expense_service.dart';
import 'package:budget_tracker/models/expense.dart';

void main() {
  final tmpDir = Directory.systemTemp.createTempSync('hive_test_');

  setUpAll(() async {
    Hive.init(tmpDir.path);
    await Hive.openBox('transactions');
  });

  tearDownAll(() async {
    if (Hive.isBoxOpen('transactions')) {
      await Hive.box('transactions').clear();
      await Hive.box('transactions').close();
    }
    await Hive.close();
    try {
      tmpDir.deleteSync(recursive: true);
    } catch (_) {}
  });

  test('ExpenseService add/load/delete works', () async {
    final svc = ExpenseService.instance;
    await svc.clearAll();

    final e = Expense(
      id: 't1',
      title: 'Coffee',
      amount: 3.5,
      date: DateTime.now(),
      category: 'Food',
    );

    await svc.addExpense(e);
    final list = svc.getExpenses();
    expect(list.length, 1);
    expect(list.first.title, 'Coffee');

    await svc.deleteExpense('t1');
    final list2 = svc.getExpenses();
    expect(list2.length, 0);
  });
}
