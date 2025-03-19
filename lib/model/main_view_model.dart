import 'package:flutter/foundation.dart';
import 'package:flutter_bucket_list/model/bucket_item.dart';

class MainViewModel extends ChangeNotifier {
  List<BucketItem> bucketList = List.of({BucketItem(name: "test 1", dueDate: DateTime.now()), BucketItem(name: "test 2", dueDate: DateTime.now())});

  List<BucketItem> get items => bucketList;

  void addItem(BucketItem item) {
    bucketList.add(item);
    sortBucketList();
    notifyListeners();
  }

  void updateItem(int index, BucketItem updatedItem) {
    if (index >= 0 && index < bucketList.length) {
      bucketList[index] = updatedItem;
      sortBucketList();
      notifyListeners();
    }
  }

  void sortBucketList() {
    bucketList.sort((a, b) {
      if (a.completed != b.completed) {
        return a.completed ? 1 : -1;
      }
      return a.dueDate.compareTo(b.dueDate);
    });
  }

}