import 'lesson.dart';
import 'review.dart';

class Ce {
  String spec;
  String desq;
  String title;
  String instructor;
  // double duration;
  List<Lesson> lessons;
  double price;
  bool isBookmarked;
  List<Review> reviews;
  String id;
  int proccess;
  DateTime dateTime;

  Ce({
    required this.desq,
    required this.proccess,
    required this.spec,
    required this.title,
    required this.instructor,
    required this.price,
    required this.dateTime,
    this.isBookmarked = false,
    required this.id,
    List<Review>? reviews,
    List<Lesson>? lessons,
  })  : reviews = reviews ?? [],
        lessons = lessons ?? [];
  // دالة لتحويل كائن Course إلى Map لتخزينه في get_storage
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      // 'duration': duration,
      'price': price,
      // 'lessons': lessons,
    };
  }

  // دالة لإنشاء كائن Course من Map تم استرداده من get_storage
  factory Ce.fromJson(Map<String, dynamic> json) {
    return Ce(
      dateTime: json['dateTime'] ?? DateTime.now(),
      proccess: json['proccess'] ?? 0,
      desq: json['desq'] ?? '',
      spec: json['spec'] ?? "Unknown",
      title: json['title'] ?? '',
      // duration: json['duration'] ?? 0.0,
      price: json['price'] ?? '',
      instructor: json['instructor'] ?? '',
      // lessons: json['lessons'] ?? <Lesson>[],
      id: json['id'] ?? '',
      isBookmarked: json['isBookmarked'] ?? false,
    );
  }
}
