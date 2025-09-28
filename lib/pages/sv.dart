import 'package:flutter/material.dart';
import 'package:flutter_application_29/pages/course_details_page.dart';
import 'package:flutter_application_29/models/course.dart';
import 'package:get_storage/get_storage.dart';

class Sv extends StatefulWidget {
  const Sv({super.key});

  @override
  State<Sv> createState() => _SvState();
}

class _SvState extends State<Sv> {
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

   double getDuration(Course course) {
    int sum = 0;
    for (var i = 0; i < course.lessons.length; i++) {
      sum += course.lessons[i].duration;
    }
    return sum.floorToDouble();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          body: SafeArea(
            child: Container(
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
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => CourseDetailsPage(
                                      desq: _courses[index].desq,
                                      index: index,
                                      spec: _courses[index].spec,
                                      title: _courses[index].title,
                                      instructor: _courses[index].instructor,
                                      duration:
                                         getDuration(_courses[index]) ,
                                      lessons: _courses[index].lessons.length,
                                      price: _courses[index].price,
                                      reviews: [],
                                      id: _courses[index].id)));
                            },
                            key: UniqueKey(),
                            child: Stack(
                              children: [
                                Container(
                                  // padding: const EdgeInsets.all(5),
                                  margin: const EdgeInsets.only(bottom: 20),
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                          color: const Color(0x47000000),
                                          offset: Offset(1, 1),
                                          blurRadius: 2,
                                          spreadRadius: 1)
                                    ],
                                    color: primaryFixed,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Hero(
                                        tag: index,
                                        child: Container(
                                          height: 150,
                                          decoration: BoxDecoration(
                                            image: const DecorationImage(
                                                fit: BoxFit.cover,
                                                image: AssetImage(
                                                  "images/1.png",
                                                )),
                                            color: Colors.grey[200],
                                            borderRadius:
                                                const BorderRadius.vertical(
                                                    top: Radius.circular(5)),
                                          ),
                                          // child: Stack(
                                          //   children: [
                                          //     // Center(
                                          //     //   child: Icon(
                                          //     //     Icons.person,
                                          //     //     size: 80,
                                          //     //     color: Colors.white,
                                          //     //   ),
                                          //     // ),
                                          //     Positioned(
                                          //       top: 10,
                                          //       right: 10,
                                          //       child: Container(
                                          //         padding: const EdgeInsets.all(8),
                                          //         decoration: BoxDecoration(
                                          //           color: Colors.white,
                                          //           borderRadius: BorderRadius.circular(8),
                                          //         ),
                                          //         child: const Icon(Icons.bookmark_border),
                                          //       ),
                                          //     ),
                                          //     Positioned(
                                          //       bottom: 10,
                                          //       right: 10,
                                          //       child: Container(
                                          //         padding: const EdgeInsets.symmetric(
                                          //           horizontal: 12,
                                          //           vertical: 6,
                                          //         ),
                                          //         decoration: BoxDecoration(
                                          //           color: Colors.white,
                                          //           borderRadius: BorderRadius.circular(20),
                                          //         ),
                                          //         child: Text(
                                          //           "${_courses[index]['price']}",
                                          //           style: const TextStyle(
                                          //             fontWeight: FontWeight.bold,
                                          //           ),
                                          //         ),
                                          //       ),
                                          //     ),
                                          //   ],
                                          // ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(15),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Chip(
                                              materialTapTargetSize:
                                                  MaterialTapTargetSize
                                                      .shrinkWrap,
                                              side: BorderSide.none,
                                              padding: EdgeInsets.all(4),
                                              avatarBoxConstraints:
                                                  BoxConstraints(
                                                      minWidth: 7,
                                                      maxWidth: 10),
                                              visualDensity: VisualDensity(
                                                  horizontal: 0.5,
                                                  vertical: -4),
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
                                                color: secoundry,
                                                fontSize: 25,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            // Text(
                                            //   _courses[index].desq,
                                            //   style: TextStyle(fontSize: 15),
                                            // ),
                                            // SizedBox(
                                            //   height: 8,
                                            // ),
                                            Row(
                                              children: [
                                                Icon(
                                                  color: Colors.grey,
                                                  Icons.person_search_outlined,
                                                  size: 12,
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  "instructer: ${_courses[index].instructor}",
                                                  style: TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.grey),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Icon(
                                                  Icons.timer_outlined,
                                                  size: 12,
                                                  color: Colors.grey,
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  getDuration(_courses[index] )>= 60
                                                      ? "duration: ${ getDuration(_courses[index] ) / 60}h"
                                                      : "duration: ${ getDuration(_courses[index] )}m",
                                                  style: TextStyle(
                                                      color: Colors.grey),
                                                )
                                              ],
                                            ),
                                            // const SizedBox(height: 8),

                                            //      MaterialButton(
                                            //       minWidth: double.infinity,
                                            //       height: 45,
                                            //       color: thirty,
                                            //         onPressed: () {},

                                            //         child: Text(
                                            //           "More details",
                                            //           style: TextStyle(
                                            //               color: secoundry,
                                            //               fontStyle: FontStyle
                                            //                   .italic),
                                            //         ),
                                            //       ),

                                            // SizedBox(
                                            //   width: 10,
                                            // ),
                                            // Icon(
                                            //   Icons.access_time,
                                            //   size: 16,
                                            //   color: Colors.grey[600],
                                            // ),
                                            // const SizedBox(width: 4),
                                            // Text(
                                            //   "${_courses[index].duration} min",
                                            //   style: TextStyle(
                                            //     color: Colors.grey[600],
                                            //     fontSize: 14,
                                            //   ),
                                            // ),
                                            // const SizedBox(width: 20),
                                            // Icon(
                                            //   Icons.book,
                                            //   size: 16,
                                            //   color: Colors.grey[600],
                                            // ),
                                            // const SizedBox(width: 4),
                                            // Text(
                                            //   "${_courses[index].lessons}",
                                            //   style: TextStyle(
                                            //     color: Colors.grey[600],
                                            //     fontSize: 14,
                                            //   ),
                                            // ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  top: 10,
                                  right: 10,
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
                                        setState(() {
                                          // _courses[index].isBookmarked =
                                          //     !_courses[index].isBookmarked;
                                          // toggleCourseBookmark(
                                          //     Course(
                                          //         title: _courses[index].title,
                                          //         instructor: _courses[index]
                                          //             .instructor,
                                          //         duration:
                                          //             _courses[index].duration,
                                          //         lessons:
                                          //             _courses[index].lessons,
                                          //         price: _courses[index].price,
                                          //         id: _courses[index].id));
                                          // updateUser(_courses[index].id);
                                        });
                                      },
                                      icon: Icon(Icons.bookmark_border),
                                      iconSize: 25,
                                    ),
                                  ),
                                ),
                              ],
                            ));
                      },
                    ),
            ),
          )),
    );
  }
}
