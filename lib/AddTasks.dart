import 'package:flutter/material.dart';
import 'package:flutter_application_29/task.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:kalender/kalender.dart';
import 'package:table_calendar/table_calendar.dart';

class Addtasks extends StatefulWidget {
  const Addtasks({super.key});

  @override
  State<Addtasks> createState() => _AddtasksState();
}

class _AddtasksState extends State<Addtasks> {
  final TextEditingController _taskController = TextEditingController();
  final DateTime _seleletedDay = DateTime.now();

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
                    focusedDay: _seleletedDay,
                    firstDay: DateTime(2025),
                    lastDay: DateTime(2026),
                    onDaySelected: (selectedDay, focusedDay) {},
                  ),
                  MaterialButton(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(15)),
                    onPressed: () {
                      _addTask(_taskController.text, _seleletedDay);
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

  final _storage = GetStorage();
  final List _tasks = [];
  void _saveCourses() {
    final taskList = _tasks.map((task) => task.toJson()).toList();
    _storage.write('myTasks', taskList);
  }

  // إضافة كورس جديد إلى القائمة
  void _addTask(String title, DateTime date) {
    setState(() {
      final newTask = Task(
        title: title,
        dateTime:
            "${_seleletedDay.dayNameEnglish} ${_seleletedDay.day} ${_seleletedDay.monthNameEnglish.substring(0, 3)} ${_seleletedDay.year}",
      );
      _tasks.add(newTask);
      _saveCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: () {}, icon: Icon(MingCute.search_2_line))
        ],
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(MingCute.left_line)),
      ),
      body: SafeArea(
          child: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "New task",
                  style: TextStyle(
                    fontSize: 40,
                    fontFamily: "IBM",
                  ),
                ),
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                      color: Color(0xffe7acd0)),
                  child: Icon(
                    OctIcons.person,
                    color: Color(0xff651c35),
                  ),
                )
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              "Title",
              style: TextStyle(fontFamily: "IBM", fontSize: 15),
            ),
            TextFormField(
              controller: _taskController,
              decoration: InputDecoration(
                prefixIconColor: Theme.of(context).colorScheme.primaryFixed,
                labelStyle: TextStyle(
                    color: Theme.of(context).colorScheme.primaryFixed),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[300],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text("Date"),
            SizedBox(
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Container(
                        alignment: Alignment.centerLeft,
                        padding: EdgeInsets.all(10),
                        height: 60,
                        decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius:
                                BorderRadius.all(Radius.circular(15))),
                        child: Text(
                          "${_seleletedDay.dayNameEnglish} ${_seleletedDay.day} ${_seleletedDay.monthNameEnglish.substring(0, 3)} ${_seleletedDay.year}",
                          style: TextStyle(fontFamily: "IBM", fontSize: 15),
                        ),
                      ),
                    ),
                    IconButton(
                        onPressed: () {
                          _displayBottomSheet();
                        },
                        icon: Icon(MingCute.calendar_2_line))
                  ]),
            ),
          ],
        ),
      )),
    );
  }
}
