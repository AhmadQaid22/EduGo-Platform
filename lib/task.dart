class Task {
  late final String title;
  late String dateTime;

  Task({required this.title, required this.dateTime});

  // دالة لتحويل كائن Course إلى Map لتخزينه في get_storage
  Map<String, dynamic> toJson() {
    return {'title': title, 'datetime': dateTime};
  }

  // دالة لإنشاء كائن Course من Map تم استرداده من get_storage
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'] ?? "",
      dateTime:   json['datetime'] ?? DateTime.now().year.toString(),
    );
  }
}
