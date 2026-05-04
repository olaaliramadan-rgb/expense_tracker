import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/expense_model.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  String selectedCategory = "Food";
  DateTime? selectedDate;

  final categories = [
    "Food",
    "Transport",
    "Shopping",
    "Bills",
    "Entertainment",
  ];

  // اختيار التاريخ
  Future<void> pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // حفظ المصروف
  void saveExpense() {
    final box = Hive.box<Expense>('expenses');

    final expense = Expense(
      title: titleController.text,
      amount: double.tryParse(amountController.text) ?? 0,
      category: selectedCategory,
      date: selectedDate ?? DateTime.now(),
    );

    box.add(expense);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Expense"),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            // TITLE
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            // AMOUNT
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Amount",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            // CATEGORY
            DropdownButtonFormField(
              value: selectedCategory,
              items: categories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(cat),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              decoration: InputDecoration(
                labelText: "Category",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            // DATE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedDate == null
                      ? "No date selected"
                      : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                ),

                ElevatedButton(
                  onPressed: pickDate,
                  child: Text("Pick Date"),
                ),
              ],
            ),

            SizedBox(height: 25),

            // SAVE BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: saveExpense,
                child: Text("Save Expense"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}