// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';

import 'package:budget_tracker/main.dart';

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

  testWidgets('App shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Budget Tracker'), findsOneWidget);
  });
}
