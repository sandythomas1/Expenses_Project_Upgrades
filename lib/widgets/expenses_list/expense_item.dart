import 'package:flutter/material.dart';
import '../../models/expense.dart';
//import 'package:intl/intl.dart';


class ExpenseItem extends StatelessWidget {
  const ExpenseItem(this.expense, this.onTap, {super.key});

  final Expense expense;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // 4. When the InkWell is tapped, call the function that was passed in
      splashColor: Theme.of(context).primaryColorLight,
      borderRadius: BorderRadius.circular(8),
      child: Card(
        // Your existing Card UI goes here
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                expense.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '\$${expense.amount.toStringAsFixed(2)}',
                  ),
                  const Spacer(), // Pushes the next items to the end
                  Row(
                    children: [
                      Icon(categoryIcons[expense.category]),
                      const SizedBox(width: 8),
                      Text(expense.formattedDate),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}