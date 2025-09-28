import 'package:flutter/material.dart';
import 'package:flutter_application_29/models/course.dart';
import 'package:flutter_application_29/pages/cdp.dart';
import 'package:flutter_application_29/pages/cp.dart';
import 'package:flutter_application_29/pages/setting.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:icons_plus/icons_plus.dart';

class SavedCoursesPage extends StatefulWidget {
  const SavedCoursesPage({super.key});

  @override
  State<SavedCoursesPage> createState() => _SvState();
}

class _SvState extends State<SavedCoursesPage> {
  final _storage = GetStorage();

  List<Course> _courses = [];

  @override
  void initState() {
    super.initState();
    _loadCourses();
  }

  // تحميل قائمة الكورسات المحفوظة عند بدء التشغيل
  void _loadCourses() {
    final storedCourses = _storage.read<List<dynamic>>('scourses');
    if (storedCourses != null) {
      setState(() {
        _courses = storedCourses.map((json) => Course.fromJson(json)).toList();
      });
    }
  }

  void _saveCourses() {
    final courseList = _courses.map((course) => course.toJson()).toList();
    _storage.write('scourses', courseList);
  }

  void _removeCourse(int index) {
    setState(() {
      _courses.removeAt(index);
      _saveCourses();
    });
  }

  double getDuration(Course course) {
    double sum = 0;
    String d = "asdas";
    for (var i = 0; i < course.lessons.length; i++) {
      sum += course.lessons[i].duration;
    }
    return sum;
  }

  Color primary = Color(0xffF5F5DC);
  Color secoundry = Color(0xFF005C5C);
  Color thirty = Color(0xFFFFD700);
  Color primaryFixed = Color.fromARGB(255, 254, 254, 249);

  Color getColor(String spec) {
    switch (spec) {
      case "Science":
        {
          return Colors.blueAccent;
        }
      case "Mathmatical":
        {
          return Colors.greenAccent;
        }
      case "Tecknology":
        {
          return Colors.purpleAccent;
        }
      default:
        {
          return Colors.blueAccent;
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    ThemeController themeController = Get.find();
    bool isDark = themeController.isDark;
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          appBar: AppBar(
            backgroundColor: isDark ? Colors.black : Colors.grey[200],
            centerTitle: true,
            title: Text(
              "Saved courses",
              style: TextStyle(
                color: themeController.isDark ? Colors.white : Colors.black,
              ),
            ),
            leading: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(
                  MingCute.left_line,
                  size: 30,
                  color: themeController.isDark ? Colors.white : Colors.black,
                )),
          ),
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: Container(
            child: _courses.isEmpty
                ? Center(
                    child: Text("No saved courses!"),
                  )
                : ListView.builder(
                    padding: EdgeInsets.all(20),
                    itemCount: _courses.isEmpty ? 0 : _courses.length,
                    itemBuilder: (BuildContext context, int index) {
                      // return Card(
                      //   child: ListTile(
                      //     title: Text("${_courses[index]}"),
                      //   ),
                      // );
                      return GestureDetector(
                          onTap: () {
                            Get.to(() => Cdp(
                                  isBookmarked: _courses[index].isBookmarked,
                                  index: index,
                                  title: _courses[index].title,
                                  instructor: _courses[index].instructor,
                                  duration: getDuration(_courses[index]),
                                  lessons: _courses[index].lessons.length,
                                  price: _courses[index].price,
                                  reviews: _courses[index].reviews,
                                  id: _courses[index].id,
                                  spec: _courses[index].spec,
                                  desq: _courses[index].desq,
                                ));
                          },
                          key: UniqueKey(),
                          child: Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                margin: const EdgeInsets.only(bottom: 20),
                                decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                        color: const Color(0x47000000),
                                        offset: Offset(1, 1),
                                        blurRadius: 2,
                                        spreadRadius: 1)
                                  ],
                                  color: themeController.isDark
                                      ? theme.secondary
                                      : primaryFixed,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Hero(
                                      tag: index,
                                      child: Container(
                                        padding: EdgeInsets.all(15),
                                        height: 150,
                                        decoration: BoxDecoration(
                                          image: const DecorationImage(
                                              fit: BoxFit.cover,
                                              image: AssetImage(
                                                "images/1.png",
                                              )),
                                          color: Colors.grey[200],
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(15)),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            height: 10,
                                          ),
                                          Chip(
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            side: BorderSide.none,
                                            padding: EdgeInsets.all(4),
                                            avatarBoxConstraints:
                                                BoxConstraints(
                                                    minWidth: 7, maxWidth: 10),
                                            visualDensity: VisualDensity(
                                                horizontal: 0.5, vertical: -4),
                                            color: WidgetStatePropertyAll(
                                                getColor(_courses[index].spec)
                                                    .withAlpha(200)),

                                            label: Text(
                                              _courses[index].spec,
                                              style: TextStyle(
                                                  color: Colors.white),
                                            ),
                                            avatar: Icon(
                                              Icons
                                                  .local_library_outlined, // أو Icons.label
                                              color: Colors.white,
                                              size: 15,
                                            ),
                                            backgroundColor: Colors
                                                .pink, // اللون الوردي المستخدم
                                            shape: StadiumBorder(),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            _courses[index].title,
                                            style: TextStyle(
                                              color: themeController.isDark
                                                  ? Color(0xFFEFEFEF)
                                                  : secoundry,
                                              fontSize: 25,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            "${_courses[index].desq.substring(0, 40)}...",
                                            style: TextStyle(
                                                fontSize: 15,
                                                color: themeController.isDark
                                                    ? Color(0xFFEFEFEF)
                                                    : Colors.black),
                                          ),
                                          SizedBox(
                                            height: 8,
                                          ),
                                          Row(
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(
                                                    color:
                                                        themeController.isDark
                                                            ? Colors.white
                                                            : const Color(
                                                                0xFF575757),
                                                    Icons
                                                        .person_search_outlined,
                                                    size: 15,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text(
                                                    _courses[index].instructor,
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        color: Colors.grey),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                width: 20,
                                              ),
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.timer_outlined,
                                                    size: 15,
                                                    color:
                                                        themeController.isDark
                                                            ? Colors.white
                                                            : const Color(
                                                                0xFF575757),
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Text(
                                                    getDuration(_courses[
                                                                index]) >=
                                                            60
                                                        ? "${(getDuration(_courses[index]) / 60).toStringAsFixed(1)}h"
                                                        : "${getDuration(_courses[index])}m",
                                                    style: TextStyle(
                                                        color: Colors.grey),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 13,
                                right: 13,
                                // padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                        172, 255, 255, 255),
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(15)),
                                  ),
                                  child: IconButton(
                                    color: Colors.black,
                                    constraints: BoxConstraints(
                                      minWidth: 50,
                                      minHeight: 50,
                                      maxHeight: 100,
                                      maxWidth: 100,
                                    ),
                                    onPressed: () {
                                      _removeCourse(index);
                                    },
                                    icon: 
                                        Icon(Icons.bookmark),
                                        
                                    iconSize: 25,
                                  ),
                                ),
                              ),
                            ],
                          ));
                    },
                  ),
          )),
    );
  }
}
