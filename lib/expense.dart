// ignore_for_file: use_key_in_widget_constructors, library_private_types_in_public_api

import 'package:flutter/material.dart';

class Expense extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense List',
      debugShowCheckedModeBanner: false,
      home: ExpenseListPage(),
    );
  }
}

class ExpenseListPage extends StatefulWidget {
  @override
  _ExpenseListPageState createState() => _ExpenseListPageState();
}

class _ExpenseListPageState extends State<ExpenseListPage> {
  final TextEditingController _controller = TextEditingController();
  List<double> expenses = [];

  void _addExpense() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        expenses.add(double.parse(_controller.text));
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Expense List'), 
      backgroundColor: Colors.blue),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Column(
              children: [
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter Amount',
                    border: OutlineInputBorder(),
                  ), 
                ),
                SizedBox(height: 15),
                ElevatedButton(onPressed: _addExpense, child: Text('Add')),
              ],
            ),

            SizedBox(height: 20),

            Expanded(
              child:
                  expenses.isEmpty
                      ? Center(child: Text('No expenses yet'))
                      : ListView.builder(
                        itemCount: expenses.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(
                              '₹ ${expenses[index].toStringAsFixed(2)}',
                            ),
                          );
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}
