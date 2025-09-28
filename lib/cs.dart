import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:table_calendar/table_calendar.dart';
import 'dart:collection';

class Taske {
  final String title;
  final String description;
  final String time;

  Taske({
    required this.title,
    required this.description,
    required this.time,
  });

  Map<String, dynamic> toJson() {
    return {'title': title, 'datetime': time, 'description': description};
  }

  factory Taske.fromJson(Map<String, dynamic> json) {
    return Taske(
        title: json['title'] ?? "",
        time: json['time'] ?? DateTime.now(),
        description: json['description']);
  }
}

// دالة لحساب الـ HashCode للتاريخ، تم نقلها خارج الكلاس
int getHashCode(DateTime key) {
  return key.day * 1000000 + key.month * 10000 + key.year;
}

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  late final ValueNotifier<List<Taske>> _selectedEvents;
  CalendarFormat _calendarFormat = CalendarFormat.week;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  // بيانات وهمية للمهام - تم التعديل لعرض جميع المهام في اليوم الحالي
  final LinkedHashMap<DateTime, List<Taske>> _events = LinkedHashMap(
    equals: isSameDay,
    hashCode: getHashCode, // الآن تستخدم الدالة العامة
  )..addAll({
      DateTime.now(): [
        Taske(
          title: 'Design Meeting',
          description: 'Make a landing page app and mobile',
          time: '09:30',
        ),
        Taske(
            title: 'Team Meeting', description: 'consectetuer', time: '10:30'),
        Taske(
            title: 'Client Update', description: 'consectetuer', time: '11:00'),
        Taske(
            title: 'Stackholder Interview',
            description: 'consectetuer',
            time: '12:30'),
      ],
      // يمكنك إضافة مهام لأيام أخرى هنا لتجربة التقويم
      DateTime.now().add(const Duration(days: 2)): [
        Taske(
            title: 'Sprint Planning',
            description: 'Plan for the next sprint',
            time: '14:00'),
      ],
    });

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
  }

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  List<Taske> _getEventsForDay(DateTime day) {
    // التنفيذ بسيط للحصول على الأحداث
    return _events[day] ?? [];
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
        _calendarFormat = CalendarFormat.week;
      });
      _selectedEvents.value = _getEventsForDay(selectedDay);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.grey[50],
          elevation: 0,
          leading: const Icon(Icons.arrow_back, color: Colors.black),
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.filter_list, color: Colors.black),
              onPressed: () {},
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'اليوم',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            // --- التقويم ---
            TableCalendar<Taske>(
              firstDay: DateTime.utc(2020, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: _focusedDay,
              selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
              calendarFormat: _calendarFormat,
              startingDayOfWeek: StartingDayOfWeek.monday,
              onDaySelected: _onDaySelected,
              eventLoader: _getEventsForDay,
              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(fontSize: 16),
                leftChevronVisible: false,
                rightChevronVisible: false,
              ),
              calendarStyle: CalendarStyle(
                todayDecoration: BoxDecoration(
                  color: Colors.deepPurple[200],
                  shape: BoxShape.circle,
                ),
                selectedDecoration: BoxDecoration(
                  color: Colors.deepPurple,
                  shape: BoxShape.circle,
                ),
                // إضافة علامة تحت الأيام التي تحتوي على مهام
                markerDecoration: BoxDecoration(
                  color: Colors.deepPurple[700],
                  shape: BoxShape.circle,
                ),
              ),
              onPageChanged: (focusedDay) {
                _focusedDay = focusedDay;
              },
            ),
            const SizedBox(height: 8.0),
            // --- قائمة المهام ---
            Expanded(
              child: ValueListenableBuilder<List<Taske>>(
                valueListenable: _selectedEvents,
                builder: (context, value, _) {
                  if (value.isEmpty) {
                    return Center(
                      child: Text("لا توجد مهام لهذا اليوم",
                          style: Theme.of(context).textTheme.displaySmall),
                    );
                  }
                  return ListView.builder(
                    itemCount: value.length,
                    itemBuilder: (context, index) {
                      return TaskCard(task: value[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // منطق إضافة مهمة جديدة
          },
          backgroundColor: Colors.deepPurple,
          child: const Icon(Icons.add),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8.0,
          child: Container(
            height: 60.0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                IconButton(icon: Icon(Icons.home_outlined), onPressed: () {}),
                IconButton(
                    icon: Icon(Icons.calendar_today_outlined),
                    onPressed: () {}),
                SizedBox(width: 40), // The space for the FAB
                IconButton(
                    icon: Icon(Icons.notifications_outlined), onPressed: () {}),
                IconButton(icon: Icon(Icons.person_outline), onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ويدجت لعرض بطاقة المهمة
class TaskCard extends StatelessWidget {
  final Taske task;
  const TaskCard({Key? key, required this.task}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // تمييز بطاقة "Design Meeting" كما في الصورة
    final bool isHighlightedCard = task.title == 'Design Meeting';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: isHighlightedCard ? Colors.deepPurple[800] : Colors.white,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                task.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isHighlightedCard ? Colors.white : Colors.black,
                ),
              ),
              Text(
                task.time,
                style: TextStyle(
                  color: isHighlightedCard ? Colors.white70 : Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            task.description,
            style: TextStyle(
              color: isHighlightedCard ? Colors.white70 : Colors.grey[600],
            ),
          ),
          // if (task.participants.isNotEmpty) ...[
          //   const SizedBox(height: 16),
          //   // --- تم التعديل هنا ---
          //   // استخدام Stack لتحقيق تأثير التداخل بدون أخطاء
          //   SizedBox(
          //     height: 30,
          //     child: Stack(
          //       children: [
          //         Positioned(
          //           left: 0,
          //           child: CircleAvatar(backgroundColor: Colors.amber, radius: 15),
          //         ),
          //         Positioned(
          //           left: 22, // 30 (القطر) - 8 (التداخل)
          //           child: CircleAvatar(backgroundColor: Colors.lightBlue, radius: 15),
          //         ),
          //         Positioned(
          //           left: 44, // 22 + 22
          //           child: CircleAvatar(backgroundColor: Colors.pink, radius: 15),
          //         ),
          //       ],
          //     ),
          //   )
          // ]
        ],
      ),
    );
  }
}
