import 'package:flutter/material.dart' hide Notification;
import 'package:flutter_application_29/Gat.dart';
import 'package:flutter_application_29/pages/cp.dart';
import 'package:flutter_application_29/pages/notification.dart';
import 'package:flutter_application_29/taskManager.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:icons_plus/icons_plus.dart';

class HomePage extends StatefulWidget {
  final List<String> imagePaths;
  const HomePage({super.key, required this.imagePaths});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List subjects = ["All", "math", "sience", "phisic", "chemistry"];
  List<Sub> subs = [
    Sub(label: "All", subs: ["Social media", "Web DEsign"]),
    Sub(label: "math", subs: ["Math 101", "Math 102"]),
    Sub(label: "sience", subs: ["mecanic movement 101", "Relative Thiory"]),
    Sub(label: "phisic", subs: ["seasion 1", "Web DEsign"]),
    Sub(label: "chemistry", subs: ["Social crack", "Web DEsign"]),
  ];

  void doSomeThing (){
    
  }
  

  String selectedSub = "All";
  ThemeController themeController = Get.find();
  @override
  Widget build(BuildContext context) {
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: themeController.isDark
              ? theme.primary
              : Color.fromARGB(255, 237, 240, 255),
          actions: [
            IconButton(
                onPressed: () {
                  Get.to(() => Notification());
                },
                icon: Icon(
                  Icons.notifications_sharp,
                  color: themeController.isDark ? Colors.white : Colors.black,
                ))
          ],
          leading: IconButton(
              onPressed: () {},
              icon: Icon(
                FontAwesomeIcons.gripLinesVertical,
                color: themeController.isDark ? Colors.white : Colors.black,
              )),
        ),
        backgroundColor: themeController.isDark
            ? theme.primary
            : Color.fromARGB(255, 237, 240, 255),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView(
              children: [
                // Header with welcome and profile
                Text(
                  'Hello',
                  style: TextStyle(
                    fontFamily: "Tajawal",
                    fontSize: 25,
                    color: themeController.isDark
                        ? const Color.fromARGB(255, 202, 202, 202)
                        : Colors.black,
                  ),
                ),
                Text(
                  GetStorage().read("userName").toString().toUpperCase(),
                  style: TextStyle(
                    fontFamily: "Tajawal",
                    color: themeController.isDark ? Colors.white : Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFB4DDFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: SizedBox(
                              width: 180,
                              height: 220,
                              child: Image.asset(widget.imagePaths.first)),
                        ),
                        Container(
                          padding: const EdgeInsets.only(
                              top: 10, bottom: 10, left: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "7 Days Free trial",
                                style: TextStyle(
                                    fontFamily: "Tajawal",
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                "50% of employees who  \n completed  Guild programs \n last year were people of color.",
                                style: TextStyle(
                                    fontFamily: "IBM",
                                    fontSize: 13,
                                    color: Colors.black),
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor:
                                          WidgetStatePropertyAll(Colors.black)),
                                  onPressed: () {},
                                  child: Text(
                                    "join",
                                    style: TextStyle(color: Colors.white),
                                  ))
                            ],
                          ),
                        ),
                      ],
                    )),
                const SizedBox(height: 20),
                // Today's Class section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Today's Class",
                      style: TextStyle(
                        color: themeController.isDark
                            ? Colors.white
                            : Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                        onPressed: () {
                          Get.to(() => Cp());
                        },
                        child: Text(
                          "See All",
                          style: TextStyle(
                            color: themeController.isDark
                                ? Colors.white
                                : Colors.black,
                          ),
                        ))
                  ],
                ),
                const SizedBox(height: 10),
                // Class cards
                SizedBox(
                    // padding: EdgeInsets.symmetric(vertical: 3),
                    height: 60,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: subjects.length,
                      itemBuilder: (context, index) {
                        return Container(
                          // width: 80,
                          margin: EdgeInsets.only(right: 10, top: 5, bottom: 5),
                          child: OutlinedButton(
                              style: ButtonStyle(
                                side: WidgetStatePropertyAll(
                                    BorderSide(width: 0)),
                                shadowColor: WidgetStatePropertyAll(
                                    const Color.fromARGB(0, 255, 255, 255)),
                                backgroundColor: selectedSub == subjects[index]
                                    ? themeController.isDark
                                        ? WidgetStatePropertyAll(
                                            Color(0xff3955ea))
                                        : WidgetStatePropertyAll(Colors.black)
                                    : WidgetStatePropertyAll(
                                        const Color(0xFFECF7FF)),
                              ),
                              onPressed: () {
                                setState(() {
                                  selectedSub = subjects[index];
                                });
                              },
                              child: Text(
                                "${subjects[index]}",
                                style: TextStyle(
                                    fontFamily: "IBM",
                                    color: selectedSub == subjects[index]
                                        ? themeController.isDark
                                            ? Colors.black
                                            : Colors.white
                                        : Colors.black),
                              )),
                        );
                      },
                    )),
                const SizedBox(height: 20),
                SizedBox(
                  height: 180,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 180,
                        // decoration: BoxDecoration(color: Colors.blueAccent),
                        child: Container(
                          decoration: BoxDecoration(
                              color: const Color(0xFF9DE0AF),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20))),
                          padding: EdgeInsets.all(15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    MingCute.school_line,
                                    size: 45,
                                    color: Colors.black,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "${subs.singleWhere((e) => e.label == selectedSub).subs.first}",
                                    style: TextStyle(
                                      fontFamily: "IBM",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              // SizedBox(
                              //   height: 10,
                              // ),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        MingCute.time_line,
                                        color: Colors.black,
                                        size: 20,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        "30 min",
                                        style: TextStyle(
                                          color: Colors.black,
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        MingCute.video_line,
                                        color: Colors.black,
                                        size: 20,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        "22 lesson",
                                        style: TextStyle(
                                          color: Colors.black,
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 180,
                        // margin: EdgeInsets.only(right: 10),
                        // decoration: BoxDecoration(color: Colors.blueAccent),
                        child: Container(
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 181, 157, 224),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(20))),
                          padding: EdgeInsets.all(15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    MingCute.web_line,
                                    size: 45,
                                    color: Colors.black,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    "${subs.singleWhere((e) => e.label == selectedSub).subs[1]}",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: "IBM",
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        MingCute.time_line,
                                        color: Colors.black,
                                        size: 20,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        "30 min",
                                        style: TextStyle(
                                          color: Colors.black,
                                        ),
                                      )
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    children: [
                                      Icon(
                                        MingCute.video_line,
                                        color: Colors.black,
                                        size: 20,
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        "22 lesson",
                                        style: TextStyle(
                                          color: Colors.black,
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Test Exam card
                SizedBox(
                  height: 20,
                ),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: themeController.isDark
                        ? Color(0xFF11283e)
                        : const Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: themeController.isDark
                              ? Color(0xffddecfe)
                              : const Color.fromRGBO(186, 228, 255, 1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.assignment,
                            color: Color(0xff11283e)),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Test Exam',
                              style: TextStyle(
                                color: themeController.isDark
                                    ? Color(0xffddecfe)
                                    : Colors.black,
                                fontSize: 18,
                                fontFamily: "IBM",
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              "Let's check your preparation",
                              style: TextStyle(
                                fontFamily: "IBM",
                                fontWeight: FontWeight.w400,
                                color: themeController.isDark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: themeController.isDark
                            ? Color(0xffddecfe)
                            : Colors.black,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
