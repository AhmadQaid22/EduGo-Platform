import 'package:flutter/material.dart';
import 'package:flutter_application_29/courseSchedulePage.dart';
import 'package:flutter_application_29/models/course.dart';
import 'package:flutter_application_29/models/review.dart';
import 'package:flutter_application_29/pages/course_reviews_page.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get_storage/get_storage.dart';
import 'package:icons_plus/icons_plus.dart';

// ignore: must_be_immutable
class Cdp extends StatefulWidget {
  int? index;
  String? id;
  String? title;
  String? instructor;
  double? duration;
  int? lessons;
  double? price;
  String? spec;
  String? desq;
  bool? isBookmarked;
  List<Review>? reviews;
  String? image;

  Cdp(
      {super.key,
      this.isBookmarked,
      this.index,
      this.spec,
      this.title,
      this.instructor,
      this.duration,
      this.lessons,
      this.price,
      this.reviews,
      this.id,
      this.desq,
      this.image});

  @override
  State<Cdp> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<Cdp> {
  List data = [];
  bool isLouding = false;

  Color primary = Color(0xffF5F5DC);
  Color secoundry = Color(0xFF005C5C);
  Color thirty = Color(0xFFFFD700);
  Color primaryFixed = Color.fromARGB(255, 254, 254, 249);

  bool _cuurentSectionIsDetails = true;

  void changeSectionToDatails() {
    if (_cuurentSectionIsDetails) {
      setState(() {
        _cuurentSectionIsDetails = false;
      });
    }
  }

  void changeSectionToReviews() {
    if (!_cuurentSectionIsDetails) {
      setState(() {
        _cuurentSectionIsDetails = true;
      });
    }
  }

  final _storage = GetStorage();

  List<Course> _courses = [];
  void _loadCourses() {
    final storedCourses = _storage.read<List<dynamic>>('scourses');
    if (storedCourses != null) {
      setState(() {
        _courses = storedCourses.map((json) => Course.fromJson(json)).toList();
        print(storedCourses.length);
      });
    }
  }

  // حفظ قائمة الكورسات
  void _saveCourses() {
    final courseList = _courses.map((course) => course.toJson()).toList();
    _storage.write('scourses', courseList);
  }

  // إضافة كورس جديد إلى القائمة
  void _addCourse(String title, double price, String instructor,
      List<Lesson> lessons, String id, String spec, String desq) {
    setState(() {
      final newCourse = Course(
          desq: desq,
          spec: spec,
          title: title,
          price: price,
          instructor: instructor,
          lessons: [],
          id: id);
      _courses.add(newCourse);
      _saveCourses();
    });
  }

  // إزالة كورس من القائمة
  void _removeCourse(int index) {
    setState(() {
      _courses.removeAt(index);
      _saveCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    ThemeController themeController = ThemeController();
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          backgroundColor: themeController.isDark ? Colors.black : Color(0xFFFDF7E3),
          body: SafeArea(
            child: Container(
              padding: EdgeInsets.all(16),
              child: isLouding == true
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    icon: Icon(
                                      MingCute.left_line,
                                      size: 30,
                                      color: themeController.isDark
                                          ? Colors.white
                                          : Colors.black,
                                    )),
                                IconButton(
                                    onPressed: () {
                                      _addCourse(
                                          widget.title!,
                                          widget.price!,
                                          widget.instructor!,
                                          [],
                                          widget.id!,
                                          widget.spec!,
                                          widget.desq!);
                                      setState(() {
                                        widget.isBookmarked !=
                                            widget.isBookmarked;
                                      });
                                    },
                                    icon: Icon(
                                      MingCute.bookmark_line,
                                      color: themeController.isDark
                                          ? Colors.white
                                          : Colors.black,
                                    ))
                              ],
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            Column(
                              children: [
                                Hero(
                                  tag: widget.index!,
                                  child: Container(
                                    height: 200,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(20)),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: AssetImage(widget.image!)),
                                      color: const Color.fromARGB(
                                          255, 238, 255, 236),
                                    ),
                                    // child: Center(
                                    //   child: Icon(
                                    //     Icons.play_circle_outline,
                                    //     size: 80,
                                    //     color: Colors.grey[100],
                                    //   ),
                                    // ),
                                  ),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  // padding: EdgeInsets.only(top: 20),
                                  decoration: BoxDecoration(
                                      // color: Colors.amber,
                                      // borderRadius: BorderRadius.vertical(top: Radius.circular(30))
                                      ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.title!,
                                        style: TextStyle(
                                          fontFamily: "Tajawal",
                                          color: themeController.isDark
                                              ? Colors.white
                                              : Colors.black,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.access_time,
                                                  size: 20,
                                                  color: themeController.isDark
                                                      ? Colors.grey[200]
                                                      : Colors.grey[600]),
                                              const SizedBox(width: 5),
                                              Text(
                                                widget.duration! >= 60
                                                    ? "${(widget.duration! / 60).toStringAsFixed(1)}h"
                                                    : "${widget.duration}m",
                                                style: TextStyle(
                                                  fontFamily: "IBM",
                                                  color: themeController.isDark
                                                      ? Colors.grey[200]
                                                      : Colors.grey[600],
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Icon(Icons.book,
                                                  size: 20,
                                                  color: themeController.isDark
                                                      ? Colors.grey[200]
                                                      : Colors.grey[600]),
                                              const SizedBox(width: 5),
                                              Text(
                                                '${widget.lessons} lessons',
                                                style: TextStyle(
                                                  fontFamily: "IBM",
                                                  color: themeController.isDark
                                                      ? Colors.grey[200]
                                                      : Colors.grey[600],
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            padding: EdgeInsets.symmetric(vertical: 5 , horizontal: 10),
                                            decoration: BoxDecoration(
                                                color: const Color.fromARGB(255, 193, 255, 212),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(30))),
                                            child: Text(
                                              '${widget.price!.toInt()} ل.س',
                                              style: TextStyle(
                                                fontFamily: "IBM",
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color:  const Color.fromARGB(
                                                        255, 0, 0, 0),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 20),
                                      SizedBox(
                                        height: 50,
                                        child: Row(
                                          children: [
                                            Container(
                                                clipBehavior: Clip.antiAlias,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(10)),
                                                ),
                                                width: 50,
                                                height: 50,
                                                child: Image.asset(
                                                    "images/e.jpg")),
                                            SizedBox(
                                              width: 10,
                                            ),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  style: TextStyle(
                                                    fontFamily: "IBM",
                                                    fontSize: 16,
                                                    color:
                                                        themeController.isDark
                                                            ? Colors.grey[200]
                                                            : Colors.grey[600],
                                                  ),
                                                  '${widget.instructor}',
                                                ),
                                                Text(
                                                  "English teacher",
                                                  style: TextStyle(
                                                    fontFamily: "IBM",
                                                    color:
                                                        themeController.isDark
                                                            ? Colors.grey[300]
                                                            : Colors.grey[600],
                                                  ),
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 20),
                                      Container(
                                        decoration: BoxDecoration(
                                            color: themeController.isDark
                                                ? theme.secondary
                                                : Colors.grey[200],
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(25))),
                                        padding:
                                            EdgeInsets.symmetric(horizontal: 4),
                                        child: Row(
                                          children: [
                                            Expanded(
                                                child: TextButton(
                                                    style: ButtonStyle(
                                                        backgroundColor: _cuurentSectionIsDetails
                                                            ? WidgetStatePropertyAll(
                                                                themeController
                                                                        .isDark
                                                                    ? Colors
                                                                        .white
                                                                    : Colors
                                                                        .white)
                                                            : WidgetStatePropertyAll(
                                                                themeController
                                                                        .isDark
                                                                    ? theme
                                                                        .secondary
                                                                    : Colors.grey[
                                                                        200])),
                                                    onPressed: () {
                                                      changeSectionToReviews();
                                                    },
                                                    child: Text(
                                                      "Details",
                                                      style: TextStyle(
                                                        fontFamily: "IBM",
                                                      ),
                                                    ))),
                                            Expanded(
                                                child: TextButton(
                                                    style: ButtonStyle(
                                                        backgroundColor: _cuurentSectionIsDetails
                                                            ? WidgetStatePropertyAll(
                                                                themeController
                                                                        .isDark
                                                                    ? theme
                                                                        .secondary
                                                                    : Colors.grey[
                                                                        200])
                                                            : WidgetStatePropertyAll(
                                                                Colors.white)),
                                                    onPressed: () {
                                                      changeSectionToDatails();
                                                    },
                                                    child: Text(
                                                      "Reviews",
                                                      style: TextStyle(
                                                        fontFamily: "IBM",
                                                      ),
                                                    )))
                                          ],
                                        ),
                                      ),
                                      Container(
                                        height: 200,
                                        padding: EdgeInsets.all(8),
                                        child: _cuurentSectionIsDetails
                                            ? Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'About this course',
                                                    style: TextStyle(
                                                      fontFamily: "IBM",
                                                      color:
                                                          themeController.isDark
                                                              ? Colors.white
                                                              : Colors.black,
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 10),
                                                  Text(
                                                    widget.desq!,
                                                    style: TextStyle(
                                                      fontFamily: "IBM",
                                                      color: themeController
                                                              .isDark
                                                          ? Colors.white
                                                          : Colors.grey[600],
                                                      height: 1.5,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 10,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            "Students",
                                                            style: TextStyle(
                                                                fontFamily:
                                                                    "IBM",
                                                                color: themeController
                                                                        .isDark
                                                                    ? Colors.grey[
                                                                        200]
                                                                    : Colors.grey[
                                                                        600],
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500),
                                                          ),
                                                          Text(
                                                            "12,123",
                                                            style: TextStyle(
                                                              fontFamily: "IBM",
                                                              color:
                                                                  themeController
                                                                          .isDark
                                                                      ? Colors
                                                                          .white
                                                                      : Colors
                                                                          .black,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                      SizedBox(
                                                        width: 100,
                                                      ),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text("Subtitle",
                                                              style: TextStyle(
                                                                  fontFamily:
                                                                      "IBM",
                                                                  color: themeController
                                                                          .isDark
                                                                      ? Colors
                                                                          .white
                                                                      : Colors
                                                                          .black,
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500)),
                                                          Text(
                                                            "english",
                                                            style: TextStyle(
                                                                fontFamily:
                                                                    "IBM",
                                                                color: themeController
                                                                        .isDark
                                                                    ? Colors
                                                                        .white
                                                                    : Colors
                                                                        .grey),
                                                          )
                                                        ],
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              )
                                            : Column(
                                                children: [
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        'Reviews',
                                                        style: TextStyle(
                                                          fontFamily: "IBM",
                                                          color: themeController
                                                                  .isDark
                                                              ? Colors.white
                                                              : Colors.black,
                                                          fontSize: 20,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      TextButton(
                                                        onPressed: () {
                                                          Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                              builder: (context) =>
                                                                  CourseReviewsPage(
                                                                reviews: widget
                                                                    .reviews!,
                                                              ),
                                                            ),
                                                          );
                                                        },
                                                        style: TextButton
                                                            .styleFrom(
                                                          foregroundColor:
                                                              Colors.deepPurple,
                                                        ),
                                                        child: Text(
                                                          'Show all ${widget.reviews!.length} Reviews',
                                                          style: TextStyle(
                                                            fontFamily: "IBM",
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  20)),
                                                      color: themeController
                                                              .isDark
                                                          ? theme.secondary
                                                          : Colors.grey[100],
                                                    ),
                                                    height: 120,
                                                    child:
                                                        widget.reviews!.isEmpty
                                                            ? Center(
                                                                child: Text(
                                                                "No Data",
                                                                style:
                                                                    TextStyle(
                                                                  fontFamily:
                                                                      "IBM",
                                                                  color: themeController
                                                                          .isDark
                                                                      ? Colors
                                                                          .white
                                                                      : Colors
                                                                          .black,
                                                                ),
                                                              ))
                                                            : Container(
                                                                // margin:
                                                                //     const EdgeInsets
                                                                //         .only(
                                                                //         top: 10),
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        15),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: themeController
                                                                          .isDark
                                                                      ? theme
                                                                          .primary
                                                                      : Colors
                                                                          .white,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              10),
                                                                  boxShadow: [
                                                                    BoxShadow(
                                                                      color: Colors
                                                                          .grey
                                                                          .withOpacity(
                                                                              0.1),
                                                                      spreadRadius:
                                                                          1,
                                                                      blurRadius:
                                                                          5,
                                                                      offset:
                                                                          const Offset(
                                                                              0,
                                                                              3),
                                                                    ),
                                                                  ],
                                                                ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Row(
                                                                      children: [
                                                                        Container(
                                                                          clipBehavior:
                                                                              Clip.antiAlias,
                                                                          decoration:
                                                                              BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(50))),
                                                                          child:
                                                                              CircleAvatar(
                                                                            radius:
                                                                                20,
                                                                            backgroundColor:
                                                                                Colors.grey[200],
                                                                            child: widget.reviews!.first.userImage.isEmpty
                                                                                ? const Icon(
                                                                                    Icons.person,
                                                                                    color: Colors.grey,
                                                                                  )
                                                                                : Image.asset(widget.reviews!.first.userImage),
                                                                          ),
                                                                        ),
                                                                        const SizedBox(
                                                                            width:
                                                                                10),
                                                                        Column(
                                                                          crossAxisAlignment:
                                                                              CrossAxisAlignment.start,
                                                                          children: [
                                                                            Text(
                                                                              widget.reviews!.first.userName,
                                                                              style: TextStyle(
                                                                                color: themeController.isDark ? Colors.white : Colors.black,
                                                                                fontWeight: FontWeight.bold,
                                                                              ),
                                                                            ),
                                                                            Text(
                                                                              '${widget.reviews!.first.date.day}/${widget.reviews!.first.date.month}/${widget.reviews!.first.date.year}',
                                                                              style: TextStyle(
                                                                                fontFamily: "IBM",
                                                                                color: themeController.isDark ? Colors.white : Colors.grey[600],
                                                                                fontSize: 12,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                        const Spacer(),
                                                                        Row(
                                                                          children: [
                                                                            const Icon(
                                                                              Icons.star,
                                                                              color: Colors.amber,
                                                                              size: 18,
                                                                            ),
                                                                            const SizedBox(width: 4),
                                                                            Text(
                                                                              widget.reviews!.first.rating.toString(),
                                                                              style: TextStyle(
                                                                                color: themeController.isDark ? Colors.white : Colors.black,
                                                                                fontWeight: FontWeight.bold,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ],
                                                                    ),
                                                                    const SizedBox(
                                                                        height:
                                                                            10),
                                                                    Text(
                                                                      widget
                                                                          .reviews!
                                                                          .first
                                                                          .comment,
                                                                      style:
                                                                          TextStyle(
                                                                        fontFamily:
                                                                            "IBM",
                                                                        color: themeController.isDark
                                                                            ? Colors.white
                                                                            : Colors.grey[700],
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                  )
                                                ],
                                              ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          width: double.infinity,
                          // padding: EdgeInsets.all(16),
                          child: MaterialButton(
                            onPressed: () {},
                            color: secoundry,
                            height: 60,
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15))),
                            child: Text(
                              "Enroll",
                              style: TextStyle(
                                  color: primary,
                                  fontSize: 30,
                                  fontFamily: "IBM",
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        )
                      ],
                    ),
            ),
          )),
    );
  }
}
