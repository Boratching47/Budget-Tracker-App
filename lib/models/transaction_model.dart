class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String category;
  final bool isIncome;
  final bool recurring;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.isIncome = false,
    this.recurring = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'date': date.toIso8601String(),
        'category': category,
        'isIncome': isIncome,
        'recurring': recurring,
      };

  factory TransactionModel.fromMap(Map m) => TransactionModel(
        id: m['id'] ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: m['title'] ?? '',
        amount: (m['amount'] ?? 0).toDouble(),
        date: DateTime.parse(m['date']),
        category: m['category'] ?? 'General',
        isIncome: m['isIncome'] ?? false,
        recurring: m['recurring'] ?? false,
      );
}
