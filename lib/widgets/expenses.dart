//  https://pub.dev/packages/toggle_switch
//   $ flutter pub add toggle_switch

// need app bar, then chart, then expenses
//import 'dart:math';
import 'dart:math';

import 'package:expenses_project/widgets/new_expense.dart';
import 'package:flutter/material.dart';
import '../models/expense.dart';
import 'expenses_list/expenses_list.dart';
import 'chart/chart.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'expenses_list/Expense_Details.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  List<Expense> _shownExpenses = [];
  Category? filterCategory;
  int? findex;

  final List<Expense> _registeredExpenses = [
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
    if (filterCategory == null || filterCategory == expense.category){
      _shownExpenses.add(expense);
    }
  });
}

void _removeExpense(Expense expense) {
  final expenseIndex = _registeredExpenses.indexOf(expense);
  final shownExpenseIndex = _shownExpenses.indexOf(expense);
  setState(() {
    _registeredExpenses.remove(expense);
    _shownExpenses.remove(expense);
  });
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      duration: const Duration(seconds: 3),
      content: const Text('Expense deleted'),
      action: SnackBarAction(
        label: 'Undo',
        // when pressing an an expense, it navigates to the details page of that expense
        onPressed: () {
          setState(() {
            _registeredExpenses.insert(expenseIndex, expense);
            if (shownExpenseIndex != -1){
              if (shownExpenseIndex == 0){
                _shownExpenses.insert(shownExpenseIndex, expense);
              }
              else{
                _shownExpenses.insert(shownExpenseIndex, expense);
              }
            }
          });
          // Navigate to the details page of the restored expense
        },
      ),
    ),
  );

}

void _showExpenseDetails(Expense expense) async {
  final updatedExpense = await Navigator.of(context).push<Expense>(
    MaterialPageRoute(
      builder: (ctx) => ExpenseDetails(expense: expense),
    ),
  );
  
  if (updatedExpense != null) {
    setState(() {
      final index = _registeredExpenses.indexWhere((e) => e.id == expense.id);
      final showIndex = _shownExpenses.indexWhere((e) => e.id == expense.id);
      if (index != -1) {
        _registeredExpenses[index] = updatedExpense;
      }
      if (showIndex != -1){
        _shownExpenses[showIndex] = updatedExpense;
      }
    });
  }
}

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    Widget mainContent = const Center(
      child: Text('No Expenses Found. Start adding some!'),
    );

    if (_shownExpenses.isNotEmpty) {
      mainContent = ExpensesList(
        expenses: _shownExpenses,
        onRemoveExpense: _removeExpense,
        onTapExpense: _showExpenseDetails, // Add this parameter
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
          ToggleSwitch(
            totalSwitches: 4,
            initialLabelIndex: findex,
            doubleTapDisable: true,
              icons: [
                categoryIcons[Category.food],
                categoryIcons[Category.travel],
                categoryIcons[Category.leisure],
                categoryIcons[Category.work]
              ],
              iconSize: 30.0,
              borderWidth: 2.0,
            activeBgColor: [Theme.of(context).colorScheme.primaryContainer],
            activeFgColor: Theme.of(context).colorScheme.onPrimaryContainer,
            inactiveBgColor: Theme.of(context).colorScheme.secondaryContainer,
            inactiveFgColor: Theme.of(context).colorScheme.onSecondaryContainer,
            onToggle: (index) {
              setState(() {
                if (index ==null){
                  _shownExpenses = [];
                  for(Expense expense in _registeredExpenses){
                    _shownExpenses.add(expense);
                  }
                  filterCategory = null;
                }
                else{
                  Category category = Category.food;
                  if (index == 1) {
                    category = Category.travel;
                  }
                  else if (index == 2) {
                    category = Category.leisure;
                  }
                  else if (index == 3) {
                    category = Category.work;
                  }
                  _shownExpenses = [];
                  for (Expense expense in _registeredExpenses){
                    if (expense.category == category){
                      _shownExpenses.add(expense);
                    }
                  }
                  filterCategory = category;
                }
                findex = index;
              });
            },
          ),
        ],
      ): Row(children: [
            Expanded(
              child: Chart(expenses: _registeredExpenses),
            ),
            Expanded(
              child: mainContent,
          ),
          ToggleSwitch(
            totalSwitches: 4,
            doubleTapDisable: true,
            initialLabelIndex: findex,
              icons: [
                categoryIcons[Category.food],
                categoryIcons[Category.travel],
                categoryIcons[Category.leisure],
                categoryIcons[Category.work]
              ],
              iconSize: 30.0,
              borderWidth: 2.0,
            isVertical: true,
            activeBgColor: [Theme.of(context).colorScheme.primaryContainer],
            activeFgColor: Theme.of(context).colorScheme.onPrimaryContainer,
            inactiveBgColor: Theme.of(context).colorScheme.secondaryContainer,
            inactiveFgColor: Theme.of(context).colorScheme.onSecondaryContainer,
            onToggle: (index) {
              setState(() {
                if (index ==null){
                  _shownExpenses = [];
                  for(Expense expense in _registeredExpenses){
                    _shownExpenses.add(expense);
                  }
                  filterCategory = null;
                }
                else{
                  Category category = Category.food;
                  if (index == 1) {
                    category = Category.travel;
                  }
                  else if (index == 2) {
                    category = Category.leisure;
                  }
                  else if (index == 3) {
                    category = Category.work;
                  }
                  _shownExpenses = [];
                  for (Expense expense in _registeredExpenses){
                    if (expense.category == category){
                      _shownExpenses.add(expense);
                    }
                  }
                  filterCategory = category;
                }
                findex = index;
              });
            },
          ),
      ],)
    );
  }
}
