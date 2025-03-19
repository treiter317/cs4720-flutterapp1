import 'package:flutter/material.dart';
import 'package:flutter_bucket_list/model/detail_view_model.dart';
import 'model/bucket_item.dart';

class DetailPage extends StatefulWidget {
  final BucketItem item;

  const DetailPage({super.key, required this.item});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late DetailViewModel viewModel;
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    viewModel = DetailViewModel();
    viewModel.loadItem(widget.item);
    _nameController = TextEditingController(text: viewModel.name);
  }

  Future<void> _selectDueDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: viewModel.dueDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        viewModel.updateDueDate(picked);
      });
    }
  }

  String formatDate(DateTime date) {
    return "${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Bucket Item'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Item Name'),
              onChanged: (newName) {
                setState(() {
                  viewModel.updateName(newName);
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
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(viewModel.completed
                    ? "Completed on ${formatDate(viewModel.completedDate!.toLocal())}"
                    : "Incomplete"),
                Checkbox(
                value: viewModel.completed,
                onChanged: (value) {
                  setState(() {
                    viewModel.toggleCompleted();
                  });
                },
                ),
            ]),
            ElevatedButton(
              onPressed: () {
                final updatedItem = BucketItem(
                  name: viewModel.name,
                  dueDate: viewModel.dueDate,
                  completed: viewModel.completed,
                  completedDate: viewModel.completedDate,
                );
                Navigator.pop(context, updatedItem);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
