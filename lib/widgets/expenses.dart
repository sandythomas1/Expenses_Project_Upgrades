// need app bar, then chart, then expenses
//import 'dart:math';

import 'package:expenses_project/widgets/new_expense.dart';
import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'expenses_list/expenses_list.dart';
import 'chart/chart.dart';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _registeredExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.69,
      date: DateTime.now(),
      category: Category.leisure,
    ),
  ];

void _openAddExpenseOverlay() {
  showModalBottomSheet(
    useSafeArea: true,
    isScrollControlled: true,
    context: context, 
    builder: (ctx) => NewExpense(onAddExpense: _addExpense),
  );
}

void _addExpense(Expense expense) {
  setState(() {
    _registeredExpenses.add(expense);
  });
}

void _removeExpense(Expense expense) {
  final expenseIndex = _registeredExpenses.indexOf(expense);
  setState(() {
    _registeredExpenses.remove(expense);
  });
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: const Duration(seconds: 3),
      content: const Text('Expense deleted'),
      action: SnackBarAction(
        label: 'Undo', 
        onPressed: () {
          setState(() {
            _registeredExpenses.insert(expenseIndex, expense);
          });
        },
      ),
    ),
  );

}

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;



    Widget mainContent = const Center(
      child: Text('No Expenses Found. Start adding some!'),
    );

    if (_registeredExpenses.isNotEmpty) {
      mainContent = ExpensesList(
        expenses: _registeredExpenses,
        onRemoveExpense: _removeExpense,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Expense Tracker'),
        actions: [
          IconButton(
            onPressed: _openAddExpenseOverlay, 
            icon: const Icon(Icons.add),
            ),
        ],
      ),
      body: width < 600 ?Column(
      children: [
        Chart(expenses: _registeredExpenses), 
        Expanded(
          child: mainContent,
          ),
        ],
      ) : Row(children: [
            Expanded(
              child: Chart(expenses: _registeredExpenses),
            ),
            Expanded(
              child: mainContent,
          ),
            int value = 0;
            int? nullableValue;
            bool positive = false;
            bool loading = false;
          AnimatedToggleSwitch<int?>.rolling(
            allowUnlistedValues: true,
            styleAnimationType: AnimationType.onHover,
            current: nullableValue,
            values: const [0, 1, 2, 3],
            onChanged: (i) => setState(() => nullableValue = i),
            iconBuilder: rollingIconBuilder,
            customStyleBuilder: (context, local, global) {
              final color = local.isValueListed
                  ? null
                  : Theme.of(context).colorScheme.error;
              return ToggleStyle(borderColor: color, indicatorColor: color);
            },
          ),
      ])
    );
  }
}