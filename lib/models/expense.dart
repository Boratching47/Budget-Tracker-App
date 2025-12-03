import 'transaction_model.dart';

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String category;
  final bool isIncome;
  final bool recurring;

  Expense({
    String? id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.isIncome = false,
    this.recurring = false,
  }) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'date': date.toIso8601String(),
        'category': category,
        'isIncome': isIncome,
        'recurring': recurring,
      };

  factory Expense.fromMap(Map m) => Expense(
        id: m['id'] ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: m['title'] ?? '',
        amount: (m['amount'] ?? 0).toDouble(),
        date: DateTime.parse(m['date']),
        category: m['category'] ?? 'General',
        isIncome: m['isIncome'] ?? false,
        recurring: m['recurring'] ?? false,
      );

  factory Expense.fromTransaction(TransactionModel t) => Expense(
        id: t.id,
        title: t.title,
        amount: t.amount,
        date: t.date,
        category: t.category,
        isIncome: t.isIncome,
        recurring: t.recurring,
      );

  TransactionModel toTransactionModel() => TransactionModel(
        id: id,
        title: title,
        amount: amount,
        date: date,
        category: category,
        isIncome: isIncome,
        recurring: recurring,
      );
}
