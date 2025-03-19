import 'package:flutter/material.dart';
import 'package:flutter_bucket_list/model/create_view_model.dart';
import 'model/bucket_item.dart';

class CreatePage extends StatefulWidget {
  const CreatePage({super.key});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  final TextEditingController _nameController = TextEditingController();
  final CreateViewModel viewModel = CreateViewModel();

  Future<void> _selectDueDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: viewModel.dueDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != viewModel.dueDate) {
      setState(() {
        viewModel.changeDueDate(picked);
      });
    }
  }

  void _submitForm() {
    if (_nameController.text.isNotEmpty) {
      final newItem = BucketItem(
        name: viewModel.name,
        dueDate: viewModel.dueDate,
      );
      Navigator.pop(context, newItem); // Navigate back to the previous screen; need to pass in the newItem
    }
  }

  String formatDate(DateTime date) {
    return "${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Bucket Item'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Name input field
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Item Name'),
              onChanged: (newName) {
                setState(() {
                  viewModel.changeName(newName);
                });
              },
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Due Date: ${formatDate(viewModel.dueDate)}',
                  style: const TextStyle(fontSize: 16),
                ),
                IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: () => _selectDueDate(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _submitForm,
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }
}