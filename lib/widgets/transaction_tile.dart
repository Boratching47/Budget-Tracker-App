import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionTile extends StatelessWidget {
  final String title;
  final double amount;
  final DateTime date;
  final String category;
  final bool isIncome;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  const TransactionTile({
    super.key,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.isIncome = false,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(title + date.toIso8601String()),
      background: Container(color: Colors.redAccent, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left: 16), child: const Icon(Icons.delete, color: Colors.white)),
      secondaryBackground: Container(color: Colors.blueGrey, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 16), child: const Icon(Icons.edit, color: Colors.white)),
      onDismissed: (_) => onDelete?.call(),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.white, Colors.white.withOpacity(0.95)]),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), Text(DateFormat.yMMMd().format(date))]),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text((isIncome ? '+ ' : '- ') + amount.toStringAsFixed(2), style: TextStyle(color: isIncome ? Colors.green : Colors.red, fontWeight: FontWeight.w600)), Text(category)]),
          ],
        ),
      ),
    );
  }
}
