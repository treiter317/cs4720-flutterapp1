import 'package:flutter/foundation.dart';
import 'bucket_item.dart';

class DetailViewModel extends ChangeNotifier {
  late String name;
  late DateTime dueDate;
  late bool completed;
  DateTime? completedDate;

  void loadItem(BucketItem item) {
    name = item.name;
    dueDate = item.dueDate;
    completed = item.completed;
    completedDate = item.completedDate;
    notifyListeners();
  }

  void updateName(String newName) {
    name = newName;
    notifyListeners();
  }

  void updateDueDate(DateTime newDate) {
    dueDate = newDate;
    notifyListeners();
  }

  void toggleCompleted() {
    completed = !completed;
    completedDate = completed ? DateTime.now() : null;
    notifyListeners();
  }

  BucketItem getUpdatedItem() {
    return BucketItem(
      name: name,
      dueDate: dueDate,
      completed: completed,
      completedDate: completedDate,
    );
  }
}
