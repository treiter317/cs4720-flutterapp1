import 'package:flutter/foundation.dart';

import 'bucket_item.dart';

class CreateViewModel extends ChangeNotifier {
  String name = "";
  DateTime dueDate = DateTime.now();

  void changeName(String newName) {
    name = newName;
    notifyListeners();
  }

  void changeDueDate(DateTime newDate) {
    dueDate = newDate;
    notifyListeners();
  }

  BucketItem createItem() {
    return BucketItem(
      name: name,
      dueDate: dueDate,
      completed: false,
    );
  }
}