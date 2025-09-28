// import 'package:flutter_application_29/models/course.dart';
// import 'package:flutter_application_29/models/lesson.dart';
// import 'package:flutter_application_29/models/review.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';

// class Coursecontroller extends GetxController {
//   final _storage = GetStorage();

//   List<Course> _courses = [];

//   // تحميل قائمة الكورسات المحفوظة عند بدء التشغيل
//   void _loadCourses() {
//     final storedCourses = _storage.read<List<dynamic>>('courses');
//     if (storedCourses != null) {
//       _courses = storedCourses.map((json) => Course.fromJson(json)).toList();
//     }
//   }

//   // حفظ قائمة الكورسات
//   void _saveCourses() {
//     final courseList = _courses.map((course) => course.toJson()).toList();
//     _storage.write('courses', courseList);
//   }

//   // إضافة كورس جديد إلى القائمة
//   void _addCourse(String title, double duration, double price,
//       String instructor, List<Lesson> lessons, String id , String spec , String desq , List<Review> reviwes) {
//     final newCourse = Course(
//         spec: spec,
//         reviews:reviwes ,
//         title: title,
//         // duration: duration,
//         price: price,
//         instructor: instructor,
//         lessons: lessons,
//         id: id, desq: desq);
//     _courses.add(newCourse);
//     _saveCourses();
//   }

//   // إزالة كورس من القائمة
//   void _removeCourse(int index) {
//     _courses.removeAt(index);
//     _saveCourses();
//   }

//   // final _storage = GetStorage();
//   // List<Course> items = [];

//   // // تحميل القائمة المحفوظة عند بدء التشغيل
//   // void loadItems() {
//   //   items = _storage.read<List<Course>>('List')?.cast<Course>() ?? [];
//   // }

//   // // حفظ القائمة
//   // void saveItems() {
//   //   _storage.write('List', items);
//   // }

//   // // إضافة عنصر جديد إلى القائمة
//   // void addItem(Course course) {
//   //   items.add(course);
//   //   saveItems();
//   // }

//   // // إزالة عنصر من القائمة
//   // void removeItem(int index) {
//   //   items.removeAt(index);
//   // }

//   // List<Course> getCourses() {
//   //   return items;
//   // }
//   @override
//   void onInit() {
//     _loadCourses();
//     print("init ==========?========");
//     super.onInit();
//   }
// }
//   //]]]]

// //   List<Course> savedCourses = [];

// //   void addCourse(Course course) {
// //     savedCourses.add(course);
// //     course.isBookmarked == true;
// //     update();
// //   }

// //   void removeCourse(Course course) {
// //     if (savedCourses.any((c) => c.id == course.id)) {
// //       savedCourses.remove(course);
// //     }
// //     update();
// //   }

// //   void toggleCourseBookmark(Course course) {
// //     if (savedCourses.any((c) => c.id == course.id)) {
// //       savedCourses.removeWhere((c) => c.id == course.id);
// //     } else {
// //       savedCourses.add(course);
// //     }
// //     update();
// //   }

// //   int get getCount {
// //     return savedCourses.length;
// //   }

// //   List<Course> get getSavedCourses {
// //     savedCourses = box.read<List<Course>>("savedCourses")!;
// //     return savedCourses;
// //   }

// //   bool getSaved(Course course) {
// //     return course.isBookmarked;
// //   }

// //   void toggleSaveState(Course course) {
// //     course.isBookmarked = !course.isBookmarked;
// //   }

  
// // }


