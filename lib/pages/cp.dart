import 'package:flutter/material.dart';
import 'package:flutter_application_29/models/review.dart';
import 'package:flutter_application_29/pages/cdp.dart';
import 'package:flutter_application_29/models/course.dart';
import 'package:flutter_application_29/models/lesson.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:table_calendar/table_calendar.dart';

class Cp extends StatefulWidget {
  const Cp({super.key});

  @override
  State<Cp> createState() => _CoursesPageState();
}

class _CoursesPageState extends State<Cp> {
  bool isLouding = false;

  int d = 40;
  DateTime? _selectedDay;
  DateTime today = DateTime.now();

  DateTime _focusedDay = DateTime.now();

  double doSomeThing(int number) {
    return number.toDouble();
  }

  List<Course> data = [
    Course(
        desq:
            "Unlock your storytelling potential. This workshop covers plot Unlock your storytelling potential. This workshop covers plot Unlock your storytelling potential. This workshop covers plot Unlock your ",
        spec: "Science",
        title: "Linear Algebra for Machine Learning",
        instructor: "Ahmad hassan",
        // duration: 90.0,
        lessons: [
          Lesson(duration: 30, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
          Lesson(duration: 40, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
        ],
        price: 25000,
        id: "1",
        reviews: [
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
        ]),
    Course(
        desq:
            "Unlock your storytelling potential. This workshop covers plot Unlock your storytelling potential. This workshop covers plot Unlock your storytelling potential. This workshop covers plot Unlock your ",
        spec: "Science",
        title: "Linear Algebra for Machine Learning",
        instructor: "Ahmad hassan",
        // duration: 90.0,
        lessons: [
          Lesson(duration: 30, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
          Lesson(duration: 40, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
        ],
        price: 25000,
        id: "1",
        reviews: [
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
        ]),
    Course(
        desq: "Unlock your storytelling potential. This workshop covers plot",
        spec: "Mathmatical",
        title: "Math 102",
        instructor: "Jamal kamal",
        // duration: 20.0,
        lessons: [
          Lesson(duration: 30, title: "intro"),
          Lesson(duration: 20, title: "intro"),
        ],
        price: 75000,
        id: "2"),
    Course(
        desq: "Unlock your storytelling potential. This workshop covers plot",
        spec: "Tecknology",
        title: "Math 103",
        instructor: "Tareq hamad",
        // duration: 50.0,
        lessons: [
          Lesson(duration: 30, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
          Lesson(duration: 40, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
        ],
        price: 70000,
        id: "3"),
  ];

  double getDuration(Course course) {
    double sum = 0;
    String d = "asdas";
    for (var i = 0; i < course.lessons.length; i++) {
      sum += course.lessons[i].duration;
    }
    return sum;
  }

  double s = 1.2;

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
      });
      print(_selectedDay);
      // getData();
    }
  }

  final _storage = GetStorage();
  List<String> items = [];

  void loadItems() {
    items = _storage.read<List<dynamic>>('CList')?.cast<String>() ?? [];
  }

  // حفظ القائمة
  void saveItems() {
    _storage.write('CVList', items);
  }

  // إضافة عنصر جديد إلى القائمة
  void addItem(Course course) {
    items.add(course.title);
    saveItems();
  }

  // إزالة عنصر من القائمة
  void removeItem(int index) {
    items.removeAt(index);
  }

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
          lessons: lessons,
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

  Color primary = Color(0xffF5F5DC);
  Color secoundry = Color(0xFF005C5C);
  Color thirty = Color(0xFFFFD700);
  Color primaryFixed = Color.fromARGB(255, 254, 254, 249);

  List<Map<String, Color>> specialists = [
    {"Science": Colors.blueAccent},
    {"Mathmatical": Colors.greenAccent},
    {"Tecknology": Colors.purpleAccent},
  ];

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

  Future<List<String>> _preloadImages() async {
    // قائمة بمسارات الصور التي يجب تحميلها
    final List<String> imagePaths = ["images/te1.png"];

    // حلقة لتمرير كل صورة إلى دالة precacheImage
    for (String path in imagePaths) {
      await precacheImage(AssetImage(path), context);
    }
    return imagePaths;
  }

  ThemeController themeController = Get.find();

  List<String> images = ["images/co1.png", "images/co2.png", "images/co3.png"];

  @override
  Widget build(BuildContext context) {
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;

    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          appBar: AppBar(
            actionsPadding: EdgeInsets.all(10),
            backgroundColor: themeController.isDark ? theme.primary : primary,
            actions: [
              IconButton(
                  onPressed: () {
                    showSearch(context: context, delegate: customDelegate());
                  },
                  icon: Icon(
                    Icons.search,
                    color: themeController.isDark ? Colors.white : Colors.black,
                  ))
            ],
          ),
          backgroundColor: themeController.isDark ? theme.primary : primary,
          body: FutureBuilder<List<String>>(
            future: _preloadImages(),
            builder:
                (BuildContext context, AsyncSnapshot<List<String>> snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                // إذا انتهى التحميل، انتقل إلى الصفحة الرئيسية ومرر البيانات
                return SafeArea(
                  child: ListView.builder(
                      padding: EdgeInsets.all(24),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            onTap: () {
                              Get.to(() => Cdp(
                                    isBookmarked: data[index].isBookmarked,
                                    index: index,
                                    title: data[index].title,
                                    instructor: data[index].instructor,
                                    duration: getDuration(data[index]),
                                    lessons: data[index].lessons.length,
                                    price: data[index].price,
                                    reviews: data[index].reviews,
                                    id: data[index].id,
                                    spec: data[index].spec,
                                    desq: data[index].desq,
                                    image: images[index % images.length],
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
                                        : Color(0xffFDF7E3),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Hero(
                                        tag: index,
                                        child: Container(
                                          padding: EdgeInsets.all(15),
                                          height: 150,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                                fit: BoxFit.cover,
                                                image: AssetImage(
                                                  images[index % 3],
                                                )),
                                            color: Colors.grey[200],
                                            borderRadius:
                                                const BorderRadius.all(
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
                                                      minWidth: 7,
                                                      maxWidth: 10),
                                              visualDensity: VisualDensity(
                                                  horizontal: 0.5,
                                                  vertical: -4),
                                              color: WidgetStatePropertyAll(
                                                  getColor(data[index].spec)
                                                      .withAlpha(200)),

                                              label: Text(
                                                data[index].spec,
                                                style: TextStyle(
                                                    fontFamily: "IBM",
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
                                              data[index].title,
                                              style: TextStyle(
                                                fontFamily: "IBM",
                                                color: themeController.isDark
                                                    ? Color(0xFFEFEFEF)
                                                    : secoundry,
                                                fontSize: 25,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              "${data[index].desq.substring(0, 40)}...",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: "IBM",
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
                                                      data[index].instructor,
                                                      style: TextStyle(
                                                          fontFamily: "IBM",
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
                                                      getDuration(data[
                                                                  index]) >=
                                                              60
                                                          ? "${(getDuration(data[index]) / 60).toStringAsFixed(1)}h"
                                                          : "${getDuration(data[index])}m",
                                                      style: TextStyle(
                                                          fontFamily: "IBM",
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
                                        setState(() {
                                          if (data[index].isBookmarked ==
                                              false) {
                                            _addCourse(
                                                data[index].title,
                                                // data[index].duration,
                                                data[index].price,
                                                data[index].instructor,
                                                data[index].lessons,
                                                data[index].id,
                                                data[index].spec,
                                                data[index].desq);
                                          }
                                        });
                                        data[index].changeSavedState();
                                      },
                                      icon: data[index].isBookmarked
                                          ? Icon(Icons.bookmark)
                                          : Icon(Icons.bookmark_border),
                                      iconSize: 25,
                                    ),
                                  ),
                                ),
                              ],
                            ));
                      }),
                );
                // العودة بـ Container فارغ لتجنب أي أخطاء أثناء الانتقال
                return Container();
              }

              // إذا كان التحميل جارياً، اعرض مؤشر التحميل
              return const Center(
                child: CircularProgressIndicator(),
              );
            },
          ),
        ));
  }

  // }),
}

class customDelegate extends SearchDelegate {
  List<Course> sections = [
    Course(
        desq:
            "Unlock your storytelling potential. This workshop covers plot Unlock your storytelling potential. This workshop covers plot Unlock your storytelling potential. This workshop covers plot Unlock your ",
        spec: "Science",
        title: "Linear Algebra for Machine Learning",
        instructor: "Ahmad hassan",
        // duration: 90.0,
        lessons: [
          Lesson(duration: 30, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
          Lesson(duration: 40, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
        ],
        price: 25000,
        id: "1",
        reviews: [
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
          Review(
              userName: "Ahmad",
              userImage: "images/e.jpg",
              rating: 4.5,
              comment:
                  " This workshop covers plot Unlock your storytelling potential",
              date: DateTime.now()),
        ]),
    Course(
        desq: "Unlock your storytelling potential. This workshop covers plot",
        spec: "Mathmatical",
        title: "Math 102",
        instructor: "Jamal kamal",
        // duration: 20.0,
        lessons: [
          Lesson(duration: 30, title: "intro"),
          Lesson(duration: 20, title: "intro"),
        ],
        price: 75000,
        id: "2"),
    Course(
        desq: "Unlock your storytelling potential. This workshop covers plot",
        spec: "Tecknology",
        title: "Math 103",
        instructor: "Tareq hamad",
        // duration: 50.0,
        lessons: [
          Lesson(duration: 30, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
          Lesson(duration: 40, title: "intro"),
          Lesson(duration: 50, title: "intro"),
          Lesson(duration: 20, title: "intro"),
        ],
        price: 70000,
        id: "3"),
  ];
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
          onPressed: () {
            query = '';
          },
          icon: Icon(Icons.clear))
    ];
    throw UnimplementedError();
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () {
          close(context, null);
        },
        icon: Icon(Icons.arrow_back));
    throw UnimplementedError();
  }

  @override
  Widget buildResults(BuildContext context) {
    // ListView.builder
    List<Course> matchQuery = [];
    for (var sec in sections) {
      if (sec.title.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(sec);
      }
    }
    return ListView.builder(
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var sec = matchQuery[index];
        return ListTile(
          title: Text(sec.title),
          subtitle: Text(sections[index].spec),
        );
      },
    );

    throw UnimplementedError();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    List<Course> matchQuery = [];
    for (var sec in sections) {
      if (sec.title.toLowerCase().contains(query.toLowerCase())) {
        matchQuery.add(sec);
      }
    }
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: matchQuery.length,
      itemBuilder: (context, index) {
        var sec = matchQuery[index];
        return Container(
          margin: EdgeInsets.only(bottom: 10),
          child: Card(
          
            child: ListTile(
              tileColor: Colors.white,
              title: Text(
                sec.title,
                style: TextStyle(color: Colors.black),
              ),
              subtitle: Text(sec.spec),
            ),
          ),
        );
      },
    );
    throw UnimplementedError();
  }
}
