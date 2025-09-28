import 'package:flutter/material.dart';
import 'package:flutter_application_29/AddTasks.dart';
import 'package:flutter_application_29/courseSchedulePage.dart';
import 'package:flutter_application_29/models/ce.dart';
import 'package:flutter_application_29/providers/LoginController.dart';
import 'package:flutter_application_29/task.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:icons_plus/icons_plus.dart';

class TaskManager extends StatefulWidget {
  const TaskManager({super.key});

  @override
  State<TaskManager> createState() => _TaskManagerState();
}

class _TaskManagerState extends State<TaskManager> {
  List<Color> colors = [
    const Color(0xFF7C4DFF),
    const Color(0xFF673AB7),
    const Color(0xFF4C2987),
  ];
  List images = ["images/111.png", "images/22.png", "images/33.png"];

  List<Ce> data = [
    Ce(
        desq: "Unlock your storytelling potential. This workshop covers plot",
        spec: "Science",
        title: "Linear Algebra for Machine Learning",
        instructor: "Ahmad hassan",
        proccess: 50,
        // duration: 90.0,
        lessons: [],
        price: 25000,
        id: "1",
        dateTime: DateTime(2025, 7, 10)),
    Ce(
        proccess: 30,
        desq: "Unlock your storytelling potential. This workshop covers plot",
        spec: "Mathmatical",
        title: "Math 102",
        instructor: "Jamal kamal",
        // duration: 20.0,
        lessons: [],
        price: 75000,
        id: "2",
        dateTime: DateTime(2025, 2, 3)),
    Ce(
        proccess: 20,
        desq: "Unlock your storytelling potential. This workshop covers plot",
        spec: "Tecknology",
        title: "Math 103",
        instructor: "Tareq hamad",
        // duration: 50.0,
        lessons: [],
        price: 70000,
        id: "3",
        dateTime: DateTime(2025, 4, 5))
  ];

  List<Color> cl = [
    Color(0xffA69CFC),
    Color(0xffF7D1AF),
    Color(0xffE5652E),
    Color(0xff11283E),
  ];

  final List<Lesson> allLessons = [
    Lesson(
        isFinished: false,
        title: 'مقدمة في البرمجة',
        courseName: 'أساسيات Flutter',
        scheduledDate: DateTime.utc(2025, 8, 24)),
    Lesson(
        isFinished: false,
        title: 'مقدمة في البرمجة',
        courseName: 'أساسيات Flutter',
        scheduledDate: DateTime.utc(2025, 8, 24)),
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
        scheduledDate: DateTime.utc(2025, 8, 26)),
    Lesson(
        isFinished: false,
        title: 'مقدمة في البرمجة',
        courseName: 'أساسيات Flutter',
        scheduledDate: DateTime.utc(2025, 8, 26)),
    Lesson(
        isFinished: false,
        title: 'مقدمة في البرمجة',
        courseName: 'أساسيات Flutter',
        scheduledDate: DateTime.utc(2025, 8, 27)),
    Lesson(
        isFinished: false,
        title: 'مقدمة في البرمجة',
        courseName: 'أساسيات Flutter',
        scheduledDate: DateTime.utc(2025, 8, 27)),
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

  List<Lesson> _getLessonsForDay(DateTime day) {
    return allLessons.where((lesson) {
      // isSameDay يتأكد من تطابق اليوم والشهر والسنة بغض النظر عن الوقت
      return isSameDay(lesson.scheduledDate, day);
    }).toList();
  }

  final _storage = GetStorage();

  List<Task> _tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  // تحميل قائمة الكورسات المحفوظة عند بدء التشغيل
  void _loadTasks() {
    final storedTasks = _storage.read<List<dynamic>>('myTasks');
    if (storedTasks != null) {
      setState(() {
        _tasks = storedTasks.map((json) => Task.fromJson(json)).toList();
        print(storedTasks.length);
      });
    }
  }

  // حفظ قائمة الكورسات
  void _saveCourses() {
    final taskList = _tasks.map((task) => task.toJson()).toList();
    _storage.write('myTasks', taskList);
  }

  // إضافة كورس جديد إلى القائمة
  void _addTask(String title, DateTime date) {
    setState(() {
      final newTask = Task(
          title: title, dateTime: "${date.year} / ${date.month} / ${date.day}");
      _tasks.add(newTask);
      _saveCourses();
    });
  }

  // إزالة كورس من القائمة
  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
      _saveCourses();
    });
  }

  // int getDateDef(int i) {
  //   if (i > 0) {
  //     if (i < 7) {
  //       return i;
  //     }
  //     else if(i >= 7 && ){

  //     }
  //   }
  // }

  DateTime fcd = DateTime.now();

  final _taskController = TextEditingController();

  var d = DateTime.now();
  DateTime selectedDay = DateTime.now();

  _displayBottomSheet() {
    return showModalBottomSheet(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
        context: context,
        builder: (context) => Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
              child: ListView(
                children: [
                  Text(
                    "Task Title",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TextFormField(
                    controller: _taskController,
                    decoration: InputDecoration(
                      prefixIconColor:
                          Theme.of(context).colorScheme.primaryFixed,
                      labelStyle: TextStyle(
                          color: Theme.of(context).colorScheme.primaryFixed),
                      // labelText: 'Password',
                      hintText: "study chapter 1",

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[300],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Start Date , time"),
                      IconButton(onPressed: () {}, icon: Icon(Icons.date_range))
                    ],
                  ),
                  TableCalendar(
                    calendarFormat: CalendarFormat.week,
                    focusedDay: fcd,
                    firstDay: DateTime(2025),
                    lastDay: DateTime(2026),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        d = selectedDay;
                        fcd = selectedDay;
                      });
                    },
                  ),
                  MaterialButton(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(15)),
                    onPressed: () {
                      _addTask(_taskController.text, d);
                      Navigator.of(context).pop();
                    },
                    height: 50,
                    color: Colors.deepPurpleAccent,
                    textColor: Colors.white,
                    child: Text("Add Task"),
                  )
                ],
              ),
            ));
  }

  ThemeController themeController = Get.find();

  DateTime focusedDay = DateTime.now();

  bool isTasks = true;
  @override
  Widget build(BuildContext context) {
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
          backgroundColor:
              themeController.isDark ? theme.primary : const Color(0xFFF3F1FF),
          body: SafeArea(
              child: Padding(
            padding: EdgeInsetsGeometry.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _user_Card(),
                  SizedBox(
                    height: 20,
                  ),
                  // _user_Hi(),
                  Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: TextFormField(
                          autovalidateMode: AutovalidateMode.disabled,
                          decoration: InputDecoration(
                            prefixIconColor: Colors.black,
                            labelStyle: TextStyle(color: Colors.grey),
                            // hintText: 'plabonux@gmail.com',
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                          flex: 1,
                          child: Container(
                            margin: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(30)),
                                color: Colors.deepOrange),
                            child: IconButton(
                              onPressed: () {},
                              icon: Icon(LineAwesome.list_ul_solid),
                            ),
                          ))
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  _myCourses(),
                  // SizedBox(
                  //   height: 10,
                  // ),
                  // _myTasks(),
                  SizedBox(
                    height: 20,
                  ),
                  _myTasks()
                  // Text("${DateTimeRange(start: DateTime(2025 , 7 ,3), end: DateTime.now()).duration.inDays}")
                ],
              ),
            ),
          ))),
    );
  }

  Widget _user_Card() {
    return Container(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hello",
          style: TextStyle(
              fontSize: 15,
              color: themeController.isDark ? Colors.white : Colors.black),
        ),
        Text(
          "${GetStorage().read("userName")}",
          style: TextStyle(
            color: themeController.isDark ? Colors.white : Colors.black,
            fontSize: 30,
            fontFamily: "IBM",
          ),
        )
      ],
    ));
  }

  Widget _user_Hi() {
    return Container(
        child: Row(
      children: [
        Container(
          height: 50,
          width: 50,
          padding: EdgeInsets.all(3),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
              color: const Color.fromARGB(255, 110, 7, 255),
              borderRadius: BorderRadius.all(Radius.circular(50))),
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(50))),
            child: Image.asset("images/e.jpg"),
          ),
        ),
        SizedBox(
          width: 20,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              GetStorage().read("userName").toString().toUpperCase(),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text("${GetStorage().read("userType")}")
          ],
        )
      ],
    ));
  }

  Widget _myCourses() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "My courses",
          style: TextStyle(
              fontSize: 30,
              color: themeController.isDark ? Colors.white : Colors.black),
        ),
        SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 20,
                children: [
                  MaterialButton(
                      color: isTasks
                          ? Colors.white
                          : const Color.fromARGB(255, 230, 226, 255),
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadiusGeometry.all(Radius.circular(15))),
                      onPressed: () {
                        setState(() {
                          if (isTasks == false) {
                            isTasks = !isTasks;
                          }
                        });
                      },
                      child: Row(
                        spacing: 5,
                        children: [
                          if (isTasks) ...[
                            Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  color: isTasks
                                      ? Colors.redAccent
                                      : const Color(0xFFE6E2FF)),
                            ),
                          ],
                          Text(
                            "My courses",
                            style: TextStyle(
                                fontFamily: "IBM", color: Colors.black),
                          ),
                        ],
                      )),
                  MaterialButton(
                      color: isTasks ? const Color(0xFFE6E2FF) : Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadiusGeometry.all(Radius.circular(15))),
                      onPressed: () {
                        setState(() {
                          if (isTasks == true) {
                            isTasks = !isTasks;
                          }
                        });
                      },
                      child: Row(
                        spacing: 5,
                        children: [
                          if (isTasks == false) ...[
                            Container(
                              width: 5,
                              height: 5,
                              decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10)),
                                  color: isTasks
                                      ? const Color(0xFFE6E2FF)
                                      : Colors.redAccent),
                            ),
                          ],
                          Text(
                            "Notes",
                            style: TextStyle(
                                fontFamily: "IBM", color: Colors.black),
                          ),
                        ],
                      )),
                ],
              ),
              if (_tasks.isNotEmpty && isTasks == false) ...[
                IconButton(
                    onPressed: () {
                      _displayBottomSheet();
                    },
                    icon: Icon(
                      MingCute.add_line,
                      color:
                          themeController.isDark ? Colors.white : Colors.black,
                    ))
              ]
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        SizedBox(
          height: 240,
          child: isTasks
              ? ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    return Container(
                      padding: EdgeInsets.all(20),
                      margin: EdgeInsets.only(right: 15),
                      width: 200,
                      decoration: BoxDecoration(
                        // color: cl[index],
                        image: DecorationImage(
                            image: AssetImage(images[index]),
                            fit: BoxFit.cover),
                        borderRadius: BorderRadius.all(Radius.circular(30)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              // padding: EdgeInsets.all(5),
                              child: Icon(
                                Icons.wifi_tethering_rounded,
                                color: Colors.white,
                                size: 40,
                              ),
                            ),
                          ),
                          Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data[index].title,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontFamily: "IBM",
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 10),
                                  decoration: BoxDecoration(
                                      color: Color(0xffd4cdff),
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(50),
                                      )),
                                  child: Text(
                                    data[index].spec,
                                    style: TextStyle(color: Colors.black),
                                  ),
                                )
                              ]),
                          // SizedBox(
                          //   height: 30,
                          //   child: Column(
                          //     children: [
                          //       Container(
                          //         child: Row(
                          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //           children: [
                          //             Text(
                          //               "proccess",
                          //               style: TextStyle(color: Colors.white),
                          //             ),
                          //             Text("${data[index].proccess}%",
                          //                 style: TextStyle(color: Colors.white))
                          //           ],
                          //         ),
                          //       ),
                          //       LinearProgressIndicator(
                          //         minHeight: 5,
                          //         borderRadius: BorderRadius.all(Radius.circular(10)),
                          //         backgroundColor:
                          //             const Color.fromARGB(123, 234, 231, 229),
                          //         valueColor: AlwaysStoppedAnimation(
                          //              cl[index].withAlpha(100)),
                          //         value: data[index].proccess.toDouble() / 100,
                          //         color: const Color.fromARGB(255, 145, 145, 145),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                    );
                  },
                )
              : _tasks.isNotEmpty
                  ? ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _tasks.length,
                      itemBuilder: (context, index) {
                        return Container(
                          padding: EdgeInsets.all(20),
                          margin: EdgeInsets.only(right: 15),
                          width: 200,
                          decoration: BoxDecoration(
                            color: cl[index % cl.length],
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      // padding: EdgeInsets.all(5),
                                      child: Icon(
                                        MingCute.document_2_line,
                                        color: Colors.white,
                                        size: 30,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        _removeTask(index);
                                      },
                                      icon: Icon(
                                        MingCute.delete_2_line,
                                        color: Colors.white,
                                        size: 30,
                                      ))
                                ],
                              ),
                              Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _tasks[index].title,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontFamily: "IBM",
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      _tasks[index].dateTime,
                                      style: TextStyle(color: Colors.white),
                                    )
                                  ]),
                            ],
                          ),
                        );
                      },
                    )
                  : InkResponse(
                    borderRadius: BorderRadius.all(Radius.circular(30)),
                      splashColor: const Color.fromARGB(255, 176, 162, 255),
                      radius: 50,
                      onTap: () {
                        _displayBottomSheet();
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(30)),
                          color: const Color.fromARGB(255, 191, 180, 255),
                        ),
                        child: SizedBox(
                          height: 70,
                          // color: Colors.amber,
                          child: Column(
                            children: [
                              Icon(
                                MingCute.add_line,
                                size: 30,
                              ),
                              Text(
                                "Add new Task",
                                style:
                                    TextStyle(fontFamily: "IBM", fontSize: 18),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
        )
      ],
    );
  }

  Widget _myTasks() {
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return Column(children: [
      Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Today tasks",
                style: TextStyle(
                    fontFamily: "IBM",
                    fontSize: 25,
                    color:
                        themeController.isDark ? Colors.white : Colors.black)),
            TextButton(
                onPressed: () {
                  Get.to(() => CourseSchedulePage());
                },
                child: Text(
                  "See All",
                  style: TextStyle(
                      color:
                          themeController.isDark ? Colors.white : Colors.black),
                ))
          ],
        ),
      ),
      Container(
        child: _getLessonsForDay(DateTime.now()).isEmpty
            ? Container(
                height: 150,
                decoration: BoxDecoration(
                  color:
                      themeController.isDark ? theme.secondary : Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  // border: Border.all(
                  //     width: 1, strokeAlign: BorderSide.strokeAlignCenter)
                ),
                child: Center(
                  child: Text(
                    "No tasks for this day",
                    style: TextStyle(
                        fontFamily: "IBM",
                        fontSize: 18,
                        color: themeController.isDark
                            ? Colors.white
                            : Colors.black),
                  ),
                ),
              )
            : Column(
                children: List.generate(2, (index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(25)),
                        color: themeController.isDark
                            ? theme.secondary
                            : const Color(0xFFFFFFFF)),
                    height: 80,
                    padding: EdgeInsets.all(10),
                    child: Container(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        // textDirection: TextDirection.rtl,
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(60)),
                              color: const Color.fromARGB(255, 154, 139, 255),
                            ),
                            child: Icon(
                              Icons.text_snippet,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(
                            width: 30,
                          ),
                          Container(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  _getLessonsForDay(DateTime.now())[index]
                                      .title,
                                  style: TextStyle(
                                      fontFamily: "IBM",
                                      fontSize: 22,
                                      color: themeController.isDark
                                          ? Colors.white
                                          : Colors.black),
                                ),
                                Text(
                                  _getLessonsForDay(DateTime.now())[index]
                                      .courseName,
                                  style: TextStyle(
                                      fontFamily: "IBM",
                                      color: themeController.isDark
                                          ? Colors.white
                                          : Colors.black),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
      ),
    ]);
  }
}
