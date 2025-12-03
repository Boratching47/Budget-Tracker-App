import 'package:flutter/material.dart';
import '../services/expense_service.dart';
import '../models/expense.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String category = "General";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Expense"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: "Title",
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter a title" : null,
              ),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Amount",
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter an amount" : null,
              ),
              DropdownButtonFormField(
                value: category,
                items: const [
                  DropdownMenuItem(value: "General", child: Text("General")),
                  DropdownMenuItem(value: "Food", child: Text("Food")),
                  DropdownMenuItem(value: "Transport", child: Text("Transport")),
                  DropdownMenuItem(value: "Shopping", child: Text("Shopping")),
                ],
                onChanged: (value) {
                  setState(() {
                    category = value!;
                  });
                },
                decoration: const InputDecoration(
                  labelText: "Category",
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Expense expense = Expense(
                      title: _titleController.text,
                      amount: double.parse(_amountController.text),
                      category: category,
                      date: DateTime.now(),
                    );

                    ExpenseService.instance.addExpense(expense);
                    Navigator.pop(context);
                  }
                },
                child: const Text("Add Expense"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
