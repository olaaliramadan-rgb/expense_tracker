import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/expense_model.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Expense>('expenses');

    return Scaffold(
      appBar: AppBar(
        title: Text("Transactions"),
      ),
      body: ListView.builder(
        itemCount: box.length,
        itemBuilder: (context, index) {
          final expense = box.getAt(index);

          return ListTile(
            title: Text(expense!.title),
            subtitle: Text(expense.category),
            trailing: Text(
              "\$${expense.amount}",
              style: TextStyle(color: Colors.red),
            ),
          );
        },
      ),
    );
  }
}