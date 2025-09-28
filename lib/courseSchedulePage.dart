// import 'package:flutter/material.dart';
// import 'package:icons_plus/icons_plus.dart';
// import 'package:kalender/kalender_extensions.dart';
// import 'package:percent_indicator/circular_percent_indicator.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:intl/date_symbol_data_local.dart';
// import 'package:timeline_tile/timeline_tile.dart';

// // ملاحظة: في تطبيق حقيقي، يفضل وضع نماذج البيانات والبيانات الوهمية في ملفات منفصلة.

// // ------------------ Data Models (نماذج البيانات) ------------------

// /// يمثل درسًا واحدًا في كورس معين
// class Lesson {
//   String title; // عنوان الدرس
//   final String courseName; // اسم الكورس الذي ينتمي إليه الدرس
//   final DateTime scheduledDate;
//   bool isFinished = false;
//   bool isDeleted = false;

//   Lesson({
//     this.isDeleted = false,
//     required this.isFinished,
//     required this.title,
//     required this.courseName,
//     required this.scheduledDate,
//   });

//   finsh() {
//     isFinished = !isFinished;
//   }

//   delete() {
//     isDeleted = !isDeleted;
//   }
// }

// final List<Lesson> allLessons = [
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'مقدمة في البرمجة',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 18)),
//   Lesson(
//       isFinished: false,
//       title: 'المتغيرات وأنواع البيانات',
//       courseName: 'أساسيات Dart',
//       scheduledDate: DateTime.utc(2025, 7, 15)),
//   Lesson(
//       isFinished: false,
//       title: 'بناء الواجهات (Widgets)',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 22)),
//   Lesson(
//       isFinished: false,
//       title: 'الدوال والتحكم في التدفق',
//       courseName: 'أساسيات Dart',
//       scheduledDate: DateTime.utc(2025, 7, 22)),
//   Lesson(
//       isFinished: false,
//       title: 'State Management',
//       courseName: 'أساسيات Flutter',
//       scheduledDate: DateTime.utc(2025, 7, 22)),
//   Lesson(
//       isFinished: false,
//       title: 'اNetworking',
//       courseName: 'Flutter متقدم',
//       scheduledDate: DateTime.utc(2025, 7, 22)),
//   Lesson(
//       isFinished: false,
//       title: 'التحريك (Animations)',
//       courseName: 'Flutter متقدم',
//       scheduledDate: DateTime.utc(2025, 7, 20)),
//   Lesson(
//       isFinished: false,
//       title: 'الاختبارات (Testing)',
//       courseName: 'Flutter متقدم',
//       scheduledDate: DateTime.utc(2025, 7, 21)),
//   Lesson(
//       isFinished: false,
//       title: 'Web Design',
//       courseName: 'Web Full Stack ',
//       scheduledDate: DateTime.utc(2025, 8, 6)),
//   Lesson(
//       isFinished: false,
//       title: 'text Widget',
//       courseName: 'Flutter 101',
//       scheduledDate: DateTime.utc(2025, 8, 6)),
// ];

// // ------------------ Course Schedule Page (صفحة جدول الدروس) ------------------
// // هذه الآن صفحة عادية يمكن التنقل إليها

// class CourseSchedulePage extends StatefulWidget {
//   const CourseSchedulePage({super.key});

//   @override
//   State<CourseSchedulePage> createState() => _CourseSchedulePageState();
// }

// class _CourseSchedulePageState extends State<CourseSchedulePage> {
//   // متغير لتخزين اليوم الذي يحدده المستخدم في التقويم
//   DateTime _selectedDay = DateTime.now();

//   // متغير لتحديد اليوم الذي يركز عليه التقويم (عادةً اليوم الحالي)
//   DateTime _focusedDay = DateTime.now();

//   // قائمة لتخزين الدروس الخاصة باليوم المحدد
//   late List<Lesson> _lessonsForSelectedDay;

//   @override
//   void initState() {
//     super.initState();
//     // تهيئة بيانات اللغة العربية للتواريخ عند بناء الصفحة لأول مرة
//     initializeDateFormatting('ar_SA', null);
//     // عند بدء تشغيل الصفحة، قم بتحميل الدروس لليوم الحالي
//     _lessonsForSelectedDay = _getLessonsForDay(_selectedDay);
//   }

//   /// دالة لفلترة قائمة الدروس الكاملة وإرجاع الدروس الخاصة بيوم معين
//   List<Lesson> _getLessonsForDay(DateTime day) {
//     return allLessons.where((lesson) {
//       // isSameDay يتأكد من تطابق اليوم والشهر والسنة بغض النظر عن الوقت
//       return isSameDay(lesson.scheduledDate, day);
//     }).toList();
//   }

//   void _getProgressPercent(DateTime day) {
//     if (_getLessonsForDay(day).isNotEmpty) {
//       setState(() {
//         per = (_getLessonsForDay(day)
//                     .where((lesson) => lesson.isFinished)
//                     .length /
//                 _getLessonsForDay(day).length)
//             .toInt();
//       });
//     }
//     print(per);
//   }

//   /// دالة يتم استدعاؤها عند اختيار يوم جديد في التقويم
//   void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
//     if (!isSameDay(_selectedDay, selectedDay)) {
//       setState(() {
//         _selectedDay = selectedDay;
//         _focusedDay = focusedDay; // تحديث اليوم الذي يركز عليه التقويم
//         _lessonsForSelectedDay = _getLessonsForDay(selectedDay);
//       });
//     }
//     _getProgressPercent(selectedDay);
//   }

//   int per = 0;

//   List<Color> colors = [
//     Color(0xffa69cfc),
//     Color(0xffc4ffa5),
//     Color(0xffd4cdff),
//     Color(0xffffeca2),
//     Color(0xffe7acd0),
//     Color(0xff3955ea),
//   ];

//   Color backColor = Color.fromARGB(255, 232, 229, 255);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//       ),
//       backgroundColor: backColor,
//       body: SafeArea(
//         child: Column(
//           // padding: EdgeInsets.all(16),
//           children: [
//             _buildTableCalendar(),
//             const SizedBox(
//               height: 20,
//             ),
//             Text('Toady Calsses',
//                 style: TextStyle(
//                   fontFamily: "IBM",
//                   fontSize: 20,
//                 )),
//             const SizedBox(
//               height: 20,
//             ),
//             Expanded(
//                 child: Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: _buildLessonsList(),
//             )),
//             // Expanded(
//             //   child: Container(
//             //       padding: EdgeInsets.all(10),
//             //       child: _buildLessonsDeleatedList()),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ويدجت لبناء التقويم وتخصيص شكله
//   Widget _buildTableCalendar() {
//     return Container(
//       padding: EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
//         color: Colors.white,
//       ),
//       child: Column(
//         children: [
//           // Row(
//           //   children: [
//           //     IconButton(
//           //         onPressed: () {
//           //           Navigator.pop(context);
//           //         },
//           //         icon: Icon(MingCute.left_line))
//           //   ],
//           // ),
//           TableCalendar<Lesson>(
//             calendarBuilders: CalendarBuilders(
//               holidayBuilder: (context, day, focusedDay) {
//                 return Container(
//                   alignment: Alignment.center,
//                   width: 50,
//                   height: 50,
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(15)),
//                       color: Color(0xFFB4AAFF)),
//                   child: Text(
//                     day.day.toString(),
//                     style: TextStyle(
//                         fontSize: 15, fontFamily: "IBM", color: Colors.white),
//                   ),
//                 );
//               },
//               disabledBuilder: (context, day, focusedDay) {
//                 return Container(
//                   alignment: Alignment.center,
//                   width: 50,
//                   height: 50,
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(15)),
//                       color: Color(0xFFB4AAFF)),
//                   child: Text(
//                     day.day.toString(),
//                     style: TextStyle(
//                         fontSize: 15, fontFamily: "IBM", color: Colors.white),
//                   ),
//                 );
//               },
//               rangeStartBuilder: (context, day, focusedDay) {
//                 return Container(
//                   alignment: Alignment.center,
//                   width: 50,
//                   height: 50,
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(15)),
//                       color: Color(0xFFB4AAFF)),
//                   child: Text(
//                     day.day.toString(),
//                     style: TextStyle(
//                         fontSize: 15, fontFamily: "IBM", color: Colors.white),
//                   ),
//                 );
//               },
//               outsideBuilder: (context, day, focusedDay) {
//                 return Container(
//                   alignment: Alignment.center,
//                   width: 50,
//                   height: 50,
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(15)),
//                       color: Color(0xFFB4AAFF)),
//                   child: Text(
//                     day.day.toString(),
//                     style: TextStyle(
//                         fontSize: 15, fontFamily: "IBM", color: Colors.white),
//                   ),
//                 );
//               },

//               rangeEndBuilder: (context, day, focusedDay) {
//                 return Container(
//                   alignment: Alignment.center,
//                   width: 50,
//                   height: 50,
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(15)),
//                       color: Color(0xFFB4AAFF)),
//                   child: Text(
//                     day.day.toString(),
//                     style: TextStyle(
//                         fontSize: 15, fontFamily: "IBM", color: Colors.white),
//                   ),
//                 );
//               },
//               selectedBuilder: (context, day, focusedDay) {
//                   return Container(
//                   alignment: Alignment.center,
//                   width: 50,
//                   height: 50,
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(15)),
//                       color: Color(0xffd4cdff)),
//                   child: Text(
//                     day.day.toString(),
//                     style: TextStyle(fontSize: 15, fontFamily: "IBM"),
//                   ),
//                 );
//               },
//               todayBuilder: (context, day, focusedDay) {
//                    return Container(
//                   alignment: Alignment.center,
//                   width: 50,
//                   height: 50,
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(15)),
//                       color: Color(0xffd4cdff)),
//                   child: Text(
//                     day.day.toString(),
//                     style: TextStyle(fontSize: 15, fontFamily: "IBM"),
//                   ),
//                 );
//               },
//               defaultBuilder: (context, day, focusedDay) {
//                 return Container(
//                   alignment: Alignment.center,
//                   width: 50,
//                   height: 50,
//                   padding: EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                       borderRadius: BorderRadius.all(Radius.circular(15)),
//                       color: Color(0xffd4cdff)),
//                   child: Text(
//                     day.day.toString(),
//                     style: TextStyle(fontSize: 15, fontFamily: "IBM"),
//                   ),
//                 );
//               },
//             ),
//             locale: 'en_US', // تحديد اللغة العربية للتقويم
//             firstDay: DateTime.utc(2024, 1, 1),
//             lastDay: DateTime.utc(2026, 12, 31),
//             focusedDay: _focusedDay,
//             selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
//             onDaySelected: _onDaySelected,
//             calendarFormat: CalendarFormat.week,
//             startingDayOfWeek:
//                 StartingDayOfWeek.saturday, // بدء الأسبوع من السبت
//             // تخصيص شكل التقويم
//             calendarStyle: CalendarStyle(
//               markerSize: 10,
//               todayDecoration: BoxDecoration(
//                 color: const Color.fromRGBO(42, 0, 150, 1).withOpacity(0.5),
//                 shape: BoxShape.circle,
//               ),
//               selectedDecoration: const BoxDecoration(
//                 color: Color(0xFF320096),
//                 shape: BoxShape.circle,
//               ),
//               markerDecoration: const BoxDecoration(
//                 color: Colors.deepOrange,
//                 shape: BoxShape.circle,
//               ),
//             ),
//             headerStyle: const HeaderStyle(
//               formatButtonVisible: false,
//               titleCentered: true,
//             ),
//             // دالة لتحديد الأيام التي تحتوي على دروس لوضع علامة تحتها
//             eventLoader: (day) {
//               return _getLessonsForDay(day);
//             },
//           ),
//           SizedBox(
//             height: 20,
//           ),
//           Container(
//             child: Container(
//               padding: EdgeInsets.all(10),
//               height: 100,
//               decoration: BoxDecoration(
//                   color: Color(0xffd4cdff),
//                   borderRadius: BorderRadius.all(Radius.circular(15))),
//               child: Row(
//                 children: [
//                   CircularPercentIndicator(
//                     progressColor: Color(0xff471044),
//                     backgroundColor: Color(0xFFcea5c7),
//                     animateFromLastPercent: true,
//                     animateToInitialPercent: true,
//                     // restartAnimation: true,
//                     animationDuration: 500,
//                     clipRotatedLinearGradient: true,
//                     percent: (_getLessonsForDay(_selectedDay)
//                             .where((les) => les.isFinished)
//                             .length /
//                         _getLessonsForDay(_selectedDay).length),
//                     animation: true,
//                     circularStrokeCap: CircularStrokeCap.round,
//                     radius: 40,
//                     center: Text(
//                         style: TextStyle(fontSize: 20, fontFamily: "IBM"),
//                         "${_getLessonsForDay(_selectedDay).isNotEmpty ? ((_getLessonsForDay(_selectedDay).where((les) => les.isFinished).length / _getLessonsForDay(_selectedDay).length) / 0.1).toInt() * 10 : 0}%"),
//                   ),
//                   SizedBox(
//                     width: 20,
//                   ),
//                   Text(
//                     "${_getLessonsForDay(_selectedDay).where((les) => les.isFinished == false).length} lessons left",
//                     style: TextStyle(fontSize: 20, fontFamily: "IBM"),
//                   )
//                 ],
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }

//   /// ويدجت لبناء قائمة الدروس أو عرض رسالة في حال عدم وجود دروس
//   Widget _buildLessonsList() {
//     if (_lessonsForSelectedDay.isEmpty) {
//       return const Center(
//         child: Text(
//           'لا توجد دروس مجدولة لهذا اليوم.',
//           style: TextStyle(fontSize: 18, color: Colors.grey),
//         ),
//       );
//     } else {
//       return ListView.builder(

//         padding: const EdgeInsets.symmetric(horizontal: 8.0),
//         itemCount: _lessonsForSelectedDay.length,
//         itemBuilder: (context, index) {
//           final lesson = _lessonsForSelectedDay[index];
//           return TimelineTile(
//             beforeLineStyle: LineStyle(
//                 color: lesson.isFinished ? Color(0xffb7e255) : Colors.grey),
//             indicatorStyle: IndicatorStyle(
//                 iconStyle: IconStyle(
//                     iconData: Icons.done,
//                     fontSize: lesson.isFinished ? 15 : 0,
//                     color: Colors.white),
//                 color:
//                     lesson.isFinished ? const Color(0xffb7e255) : Colors.grey,
//                 width: 30),
//             hasIndicator: true,
//             isFirst: index == 0 ? true : false,
//             isLast: index == _lessonsForSelectedDay.length - 1 ? true : false,
//             alignment: TimelineAlign.start,
//             endChild: Container(
//                 clipBehavior: Clip.antiAlias,
//                 margin: EdgeInsets.only(right: 20, left: 20, bottom: 10),
//                 padding: EdgeInsets.all(10),
//                 height: 100,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.all(Radius.circular(20)),
//                   color: Colors.white,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       spacing: 10,
//                       children: [Container(
//                       padding: EdgeInsets.all(15),
//                       decoration: BoxDecoration(
//                           color: Color(0xFF6952FF),
//                           borderRadius: BorderRadius.all(Radius.circular(50))),
//                       child: Icon(
//                         MingCute.document_2_line,
//                         color: Colors.white,
//                       ),
//                     ),

//                     Text(
//                       lesson.title,
//                       style: TextStyle(fontFamily: "IBM", fontSize: 18),
//                     ),],
//                     ),
//                     IconButton(
//                         onPressed: () {
//                           setState(() {
//                             lesson.finsh();
//                           });
//                         },
//                         icon: Icon(Icons.done))
//                   ],
//                 )),
//           );
//         },
//       );
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_application_29/pages/darkModePage.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:kalender/kalender.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:timeline_tile/timeline_tile.dart';

// ملاحظة: في تطبيق حقيقي، يفضل وضع نماذج البيانات والبيانات الوهمية في ملفات منفصلة.

// ------------------ Data Models (نماذج البيانات) ------------------

/// يمثل درسًا واحدًا في كورس معين
class Lesson {
  String title; // عنوان الدرس
  final String courseName; // اسم الكورس الذي ينتمي إليه الدرس
  final DateTime scheduledDate;
  bool isFinished = false;
  bool isDeleted = false;

  Lesson({
    this.isDeleted = false,
    required this.isFinished,
    required this.title,
    required this.courseName,
    required this.scheduledDate,
  });

  finsh() {
    isFinished = !isFinished;
  }

  delete() {
    isDeleted = !isDeleted;
  }
}

final List<Lesson> allLessons = [
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 25)),
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 25)),
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 25)),
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 25)),
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 25)),
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 25)),
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 25)),
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 25)),
  Lesson(
      isFinished: false,
      title: 'مقدمة في البرمجة',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 27)),
  Lesson(
      isFinished: false,
      title: 'المتغيرات وأنواع البيانات',
      courseName: 'أساسيات Dart',
      scheduledDate: DateTime.utc(2025, 8, 28)),
  Lesson(
      isFinished: false,
      title: 'Web Design',
      courseName: 'Web Full Stack ',
      scheduledDate: DateTime.utc(2025, 8, 28)),
  Lesson(
      isFinished: false,
      title: 'text Widget',
      courseName: 'Flutter 101',
      scheduledDate: DateTime.utc(2025, 8, 29)),
  Lesson(
      isFinished: false,
      title: 'إدارة الحالة (State Management)',
      courseName: 'أساسيات Flutter',
      scheduledDate: DateTime.utc(2025, 8, 29)),
  Lesson(
      isFinished: false,
      title: 'التعامل مع الشبكات (Networking)',
      courseName: 'Flutter متقدم',
      scheduledDate: DateTime.utc(2025, 8, 29)),
  Lesson(
      isFinished: false,
      title: 'التحريك (Animations)',
      courseName: 'Flutter متقدم',
      scheduledDate: DateTime.utc(2025, 7, 22)),
  Lesson(
      isFinished: false,
      title: 'الاختبارات (Testing)',
      courseName: 'Flutter متقدم',
      scheduledDate: DateTime.utc(2025, 7, 21)),
];

// ------------------ Course Schedule Page (صفحة جدول الدروس) ------------------
// هذه الآن صفحة عادية يمكن التنقل إليها

class CourseSchedulePage extends StatefulWidget {
  const CourseSchedulePage({super.key});

  @override
  State<CourseSchedulePage> createState() => _CourseSchedulePageState();
}

class _CourseSchedulePageState extends State<CourseSchedulePage> {
  // متغير لتخزين اليوم الذي يحدده المستخدم في التقويم
  DateTime _selectedDay = DateTime.now();

  // متغير لتحديد اليوم الذي يركز عليه التقويم (عادةً اليوم الحالي)
  DateTime _focusedDay = DateTime.now();

  // قائمة لتخزين الدروس الخاصة باليوم المحدد
  late List<Lesson> _lessonsForSelectedDay;

  @override
  void initState() {
    super.initState();
    // تهيئة بيانات اللغة العربية للتواريخ عند بناء الصفحة لأول مرة
    initializeDateFormatting('ar_SA', null);
    // عند بدء تشغيل الصفحة، قم بتحميل الدروس لليوم الحالي
    _lessonsForSelectedDay = _getLessonsForDay(_selectedDay);
  }

  /// دالة لفلترة قائمة الدروس الكاملة وإرجاع الدروس الخاصة بيوم معين
  List<Lesson> _getLessonsForDay(DateTime day) {
    return allLessons.where((lesson) {
      // isSameDay يتأكد من تطابق اليوم والشهر والسنة بغض النظر عن الوقت
      return isSameDay(lesson.scheduledDate, day);
    }).toList();
  }

  void _getProgressPercent(DateTime day) {
    if (_getLessonsForDay(day).isNotEmpty) {
      setState(() {
        per = (_getLessonsForDay(day)
                    .where((lesson) => lesson.isFinished)
                    .length /
                _getLessonsForDay(day).length)
            .toInt();
      });
    }
    print(per);
  }

  /// دالة يتم استدعاؤها عند اختيار يوم جديد في التقويم
  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay; // تحديث اليوم الذي يركز عليه التقويم
        _lessonsForSelectedDay = _getLessonsForDay(selectedDay);
      });
    }
    _getProgressPercent(selectedDay);
  }

  int per = 0;

  List<Color> colors = [
    Color.fromARGB(255, 166, 91, 246),
    Color(0xffffd729),
    Color(0xffc7ef59),
    Color(0xffe7acd0),
    Color(0xffA69CFC),
    Color(0xffA7BD9A),
  ];
  List<Color> backColors = [
    Color(0xffE7ACD0),
    Color(0xffFFECA2),
    Color(0xffA7BD9A),
    Color(0xff6577FE),
    Color(0xffA69CFC),
    Color(0xffC7EF59),
  ];

  Color topColor = Color(0xff8943ff);
  Color dayColor = Color(0xff6722ff);

  Color backColor = Color.fromARGB(255, 232, 229, 255);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(
              MingCute.left_line,
              color: Colors.white,
            )),
        backgroundColor: topColor,
      ),
      backgroundColor: backColor,
      body: SafeArea(
        child: Column(
          // padding: EdgeInsets.all(16),
          children: [
            _buildTableCalendar(),

            Expanded(child: _buildLessonsList()),
            // Expanded(
            //   child: Container(
            //       padding: EdgeInsets.all(10),
            //       child: _buildLessonsDeleatedList()),
            // ),
          ],
        ),
      ),
    );
  }

  /// ويدجت لبناء التقويم وتخصيص شكله
  Widget _buildTableCalendar() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        // borderRadius: BorderRadius.vertical(bottom: Radius.circular(35)),
        color: topColor,
      ),
      child: Column(
        children: [
          // Row(
          //   children: [
          //     IconButton(
          //         onPressed: () {
          //           Navigator.pop(context);
          //         },
          //         icon: Icon(MingCute.left_line))
          //   ],
          // ),
          TableCalendar<Lesson>(
            calendarBuilders: CalendarBuilders(
              headerTitleBuilder: (context, day) {
                return Container(
                  child: Text(
                    "${day.dayNameEnglish} ${day.day} ${day.monthNameEnglish.substring(0, 3)} ${day.year}",
                    style: TextStyle(
                        fontFamily: "IBM", fontSize: 15, color: Colors.white),
                  ),
                );
              },
              dowBuilder: (context, day) {
                return Container(
                  child: Center(
                    child: Text(
                      day.dayNameEnglish.substring(0, 3),
                      style: TextStyle(
                          color: const Color.fromARGB(255, 232, 232, 232)),
                    ),
                  ),
                );
              },
              prioritizedBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color:
                        isSameDay(day, _selectedDay) ? Colors.white : dayColor,
                  ),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        fontSize: 15,
                        fontFamily: "IBM",
                        color: isSameDay(day, _selectedDay)
                            ? Colors.black
                            : Colors.white),
                  ),
                );
              },
              withinRangeBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: dayColor,
                  ),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        fontSize: 15, fontFamily: "IBM", color: Colors.white),
                  ),
                );
              },
              holidayBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(15)),
                    color: dayColor,
                  ),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        fontSize: 15, fontFamily: "IBM", color: Colors.white),
                  ),
                );
              },
              disabledBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      color: dayColor),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        fontSize: 15, fontFamily: "IBM", color: Colors.white),
                  ),
                );
              },
              rangeStartBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      color: dayColor),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        fontSize: 15, fontFamily: "IBM", color: Colors.white),
                  ),
                );
              },
              outsideBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      color: Color(0xFFB4AAFF)),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        fontSize: 15, fontFamily: "IBM", color: Colors.white),
                  ),
                );
              },
              rangeEndBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      color: dayColor),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        fontSize: 15, fontFamily: "IBM", color: Colors.white),
                  ),
                );
              },
              selectedBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      color: Colors.white),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        fontSize: 15, fontFamily: "IBM", color: Colors.white),
                  ),
                );
              },
              todayBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      color: Color.fromARGB(255, 90, 74, 195)),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(fontSize: 15, fontFamily: "IBM"),
                  ),
                );
              },
              defaultBuilder: (context, day, focusedDay) {
                return Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 50,
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      color: dayColor),
                  child: Text(
                    day.day.toString(),
                    style: TextStyle(
                        color: Colors.white, fontSize: 15, fontFamily: "IBM"),
                  ),
                );
              },
            ),
            locale: 'en_US', // تحديد اللغة العربية للتقويم
            firstDay: DateTime.utc(2024, 1, 1),
            lastDay: DateTime.utc(2026, 12, 31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
            onDaySelected: _onDaySelected,
            calendarFormat: CalendarFormat.week,
            startingDayOfWeek:
                StartingDayOfWeek.saturday, // بدء الأسبوع من السبت
            // تخصيص شكل التقويم
            calendarStyle: CalendarStyle(
              markerSize: 10,
              todayDecoration: BoxDecoration(
                color: const Color(0xFF2A0096).withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              selectedDecoration: const BoxDecoration(
                color: Color(0xFF320096),
                shape: BoxShape.circle,
              ),
              markerDecoration: const BoxDecoration(
                color: Colors.deepOrange,
                shape: BoxShape.circle,
              ),
            ),
            headerStyle: const HeaderStyle(
              formatButtonVisible: false,
              titleCentered: true,
            ),
            // دالة لتحديد الأيام التي تحتوي على دروس لوضع علامة تحتها
            eventLoader: (day) {
              return _getLessonsForDay(day);
            },
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            child: Container(
              padding: EdgeInsets.all(10),
              height: 100,
              decoration: BoxDecoration(
                  color: themeController.isDark
                      ? Color.fromARGB(255, 61, 51, 122)
                      : Color.fromARGB(255, 173, 160, 255),
                  borderRadius: BorderRadius.all(Radius.circular(15))),
              child: Row(
                children: [
                  CircularPercentIndicator(
                    progressColor: _getLessonsForDay(_selectedDay)
                                .where((les) => les.isFinished)
                                .length ==
                            _getLessonsForDay(_selectedDay).length
                        ? Color(0xffb7e255)
                        : themeController.isDark
                            ? topColor
                            : Color(0xff471044),
                    backgroundColor: topColor.withValues(alpha: 0.2),
                    animateFromLastPercent: true,
                    animateToInitialPercent: true,
                    // restartAnimation: true,
                    animationDuration: 500,
                    clipRotatedLinearGradient: true,
                    percent: (_getLessonsForDay(_selectedDay)
                            .where((les) => les.isFinished)
                            .length /
                        _getLessonsForDay(_selectedDay).length),
                    animation: true,
                    circularStrokeCap: CircularStrokeCap.round,
                    radius: 40,
                    center: Text(
                        style: TextStyle(fontSize: 20, fontFamily: "IBM"),
                        "${_getLessonsForDay(_selectedDay).isNotEmpty ? ((_getLessonsForDay(_selectedDay).where((les) => les.isFinished).length / _getLessonsForDay(_selectedDay).length) / 0.1).toInt() * 10 : 0}%"),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    _getLessonsForDay(_selectedDay).isEmpty
                        ? "No taks for this day"
                        : _getLessonsForDay(_selectedDay)
                                    .where((les) => les.isFinished)
                                    .length ==
                                _getLessonsForDay(_selectedDay).length
                            ? "Done"
                            : " ${_getLessonsForDay(_selectedDay).where((les) => les.isFinished == false).length} lessons left",
                    style: TextStyle(fontSize: 20, fontFamily: "IBM"),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ويدجت لبناء قائمة الدروس أو عرض رسالة في حال عدم وجود دروس
  Widget _buildLessonsList() {
    ThemeController themeController = Get.find();
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    if (_lessonsForSelectedDay.isEmpty) {
      return Container(
        color: topColor,
        child: Container(
          decoration: BoxDecoration(
              color: themeController.isDark ? theme.primary : Color(0xffFDF8F8),
              borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
          child: const Center(
            child: Text(
              'لا توجد دروس مجدولة لهذا اليوم.',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ),
        ),
      );
    } else {
      return Container(
        decoration: BoxDecoration(
          color: topColor,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          decoration: BoxDecoration(
              color: themeController.isDark ? theme.primary : Color(0xffFDF8F8),
              borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
          child: ListView.builder(
            // padding: const EdgeInsets.symmetric(horizontal: 8.0),
            itemCount: _lessonsForSelectedDay.length,
            itemBuilder: (context, index) {
              final lesson = _lessonsForSelectedDay[index];
              return TimelineTile(
                beforeLineStyle: LineStyle(
                  color: lesson.isFinished
                      ? Color(0xffb7e255)
                      : Color.fromARGB(255, 212, 212, 212),
                ),
                indicatorStyle: IndicatorStyle(
                    iconStyle: IconStyle(
                        iconData: Icons.done,
                        fontSize: lesson.isFinished ? 15 : 0,
                        color: Colors.white),
                    color: lesson.isFinished
                        ? const Color(0xffb7e255)
                        : Color.fromARGB(255, 212, 212, 212),
                    width: 30),
                hasIndicator: true,
                isFirst: index == 0 ? true : false,
                isLast:
                    index == _lessonsForSelectedDay.length - 1 ? true : false,
                alignment: TimelineAlign.start,
                endChild: Container(
                    clipBehavior: Clip.antiAlias,
                    margin: EdgeInsets.only(right: 20, left: 20, bottom: 10),
                    padding: EdgeInsets.all(10),
                    height: 70,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      color: backColors[index % backColors.length],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 10,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(50))),
                              child: Icon(
                                MingCute.document_3_line,
                                color: backColors[index % backColors.length],
                              ),
                            ),
                            Text(
                              lesson.title,
                              style: TextStyle(
                                color: Colors.black,
                                  fontFamily: "IBM",
                                  fontSize: 18,
                                  decoration: lesson.isFinished
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none),
                            ),
                          ],
                        ),
                        IconButton(
                            onPressed: () {
                              setState(() {
                                lesson.finsh();
                              });
                            },
                            icon: Icon(Icons.done, color: Colors.black))
                      ],
                    )),
              );
            },
          ),
        ),
      );
    }
  }
}
