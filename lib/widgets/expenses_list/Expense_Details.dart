import 'package:flutter/material.dart';
import 'package:expenses_project/models/expense.dart';
// import 'package:expenses_project/widgets/chart/chart.dart';

// new expense details page
// when an expense is clicked, it opens a new screen with the details of the expense
// it will have a note section that users can add notes to the expense


// now i just need to actually save the notes to the expense
// for now, just save it locally in the state of this widget

// once the user clicks save notes, along with the snackbar confirmation,
// it should update the expense in the main list of expenses in the Expenses widget
// this will require passing a callback function from the Expenses widget to this widget

class ExpenseDetails extends StatefulWidget {
  const ExpenseDetails({super.key, required this.expense});

  final Expense expense;

  @override
  State<ExpenseDetails> createState() => _ExpenseDetailsState();
}

class _ExpenseDetailsState extends State<ExpenseDetails> {
  late TextEditingController _notesController;

  @override
  void initState() {
    super.initState();
    _notesController = TextEditingController(text: widget.expense.notes);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(widget.expense.title),
        backgroundColor: Color.fromARGB(255, 67, 5, 125)
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            // Expense Details Card
            Card(
              elevation: 4,
              child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                Text(
                  'Expense Details',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                  Icon(
                    categoryIcons[widget.expense.category],
                    size: 24,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.expense.category.name.toUpperCase(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    ),
                  ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Text(
                    'Amount:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    '\$${widget.expense.amount.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Text(
                    'Date:',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Text(
                    widget.expense.formattedDate,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  ],
                ),
                ],
              ),
              ),
            ),
            const SizedBox(height: 20),
            // Notes Section
            Text(
              'Notes',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                controller: _notesController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                decoration: const InputDecoration(
                  hintText: 'Add notes about this expense...',
                  border: InputBorder.none,
                ),
                ),
              ),
              ),
            ),
            const SizedBox(height: 16),
            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
              onPressed: () {
                // Update the expense with new notes using copyWith
                final updatedExpense = widget.expense.copyWith(
                  notes: _notesController.text,
                );
                
                Navigator.of(context).pop(updatedExpense);
                
                ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notes saved successfully!'),
                  duration: Duration(seconds: 2),
                ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                'Save Notes',
                style: TextStyle(fontSize: 16),
              ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}