class BucketItem {
  String name;
  DateTime dueDate;
  bool completed;
  DateTime? completedDate;


  BucketItem({
    required this.name,
    required this.dueDate,
    this.completed = false,
    this.completedDate
  });

  BucketItem copyWith({
    String? id,
    String? name,
    DateTime? dueDate,
    bool? completed,
    DateTime? completedDate,
  }) {
    return BucketItem(
      name: name ?? this.name,
      dueDate: dueDate ?? this.dueDate,
      completed: completed ?? this.completed,
      completedDate: completedDate ?? this.completedDate,
    );
  }

}