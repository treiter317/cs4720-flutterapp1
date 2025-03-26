import 'package:flutter/material.dart';
import 'package:flutter_bucket_list/model/main_view_model.dart';

import 'create_item.dart';
import 'item_detail.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: const MyHomePage(title: 'UVA Bucket List Manager'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final MainViewModel viewModel = MainViewModel();

  String formatDate(DateTime date) {
    return "${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListenableBuilder(
          listenable: viewModel, // Listen for changes
          builder: (context, child) {
            return viewModel.items.isEmpty
                ? const Center(
                    child: Padding(padding: EdgeInsets.all(16.0),
                        child: Text(
                          "Nothing in your bucket list yet. Add some below!",
                          style: TextStyle(fontSize: 22),
                          textAlign: TextAlign.center, // Centers the text within the Text widget
                        ),
                    )
                  )
                : ListView.separated(
              padding: EdgeInsets.all(20),
              scrollDirection: Axis.vertical,
              itemCount: viewModel.items.length,
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox(height: 20);
              },
              itemBuilder: (context, index) {
                final item = viewModel.items[index];
                return ListTile(
                  title: Text(item.name),
                  tileColor: item.completed ? Colors.grey : Colors.grey[300],
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Due: ${formatDate(item.dueDate.toLocal())}"),
                      Text(item.completed
                          ? "Completed on ${formatDate(item.completedDate!.toLocal())}"
                          : "Incomplete"),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: item.completed,
                        onChanged: (value) {
                          viewModel.updateItem(
                            index,
                            item.copyWith(
                              completed: value,
                              completedDate: value! ? DateTime.now() : null,
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          final updatedItem = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailPage(item: item),
                            ),
                          );
                          if (updatedItem != null) {
                            viewModel.updateItem(index, updatedItem);
                          }
                        }
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newItem = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CreatePage(),
            ),
          );
          if (newItem != null) {
            viewModel.addItem(newItem);
          }
        },
        tooltip: 'Create',
        child: const Icon(Icons.add),
      ),
    );
  }
}
