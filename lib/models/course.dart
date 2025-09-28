import 'dart:ffi';

import 'lesson.dart';
import 'review.dart';

class Course {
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

  Course({
    required this.desq,
    required this.spec,
    required this.title,
    required this.instructor,
    // required this.duration,
    required this.price,
    this.isBookmarked = false,
    required this.id,
    List<Review>? reviews,
    List<Lesson>? lessons,
  })  : reviews = reviews ?? [],
        lessons = lessons ?? [];

  changeSavedState() {
    this.isBookmarked =! this.isBookmarked;
  }

  // دالة لتحويل كائن Course إلى Map لتخزينه في get_storage
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'desq': desq,
      'spec': spec,
      'instructor': instructor,
      'isBookmarked': isBookmarked,
      'id': id.toString(),
      'price': price,
      'reviews': reviews,
    };
  }

  // دالة لإنشاء كائن Course من Map تم استرداده من get_storage
  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      desq: json['desq'] ?? '',
      spec: json['spec'] ?? "Unknown",
      title: json['title'] ?? '',
      // duration: json['duration'] ?? 0.0,
      price: json['price'] ?? 0.0,
      instructor: json['instructor'] ?? '',
      // lessons: json['lessons'] ?? <Lesson>[],
      id: json['id'] ?? '',
      isBookmarked: json['isBookmarked'] ?? false,
    );
  }
}
