import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_29/pages/home_page.dart';
import 'package:flutter_application_29/models/icons.dart';
import 'package:flutter_application_29/pages/cp.dart';
import 'package:flutter_application_29/pages/pr.dart';
import 'package:flutter_application_29/pages/setting.dart';
import 'package:flutter_application_29/providers/LoginController.dart';
import 'package:flutter_application_29/taskManager.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';

class MainScreen extends StatefulWidget {
    final List<String> imagePaths;

  const MainScreen({super.key ,required this.imagePaths});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  bool isDark = false;
  // final Coursecontroller controller =
  //     Get.put(Coursecontroller(), permanent: true);

  void change() {
    setState(() {
      isDark = !isDark;
      if (kDebugMode) {
        print(isDark);
      }
    });
  }

  final List<Widget> _pages = <Widget>[
    const HomePage(imagePaths: ["images/te1.png"],),
    Cp(),
    const TaskManager(),
    Pr(),
  ];

  List<iconlist> navIcons = [
    iconlist(unSelected: MingCute.home_4_line, selected: MingCute.home_4_fill),
    iconlist(
        unSelected: MingCute.search_3_line, selected: MingCute.search_3_fill),
    iconlist(
        unSelected: MingCute.classify_2_line,
        selected: MingCute.classify_2_fill),
    iconlist(unSelected: OctIcons.person, selected: OctIcons.person_fill),
  ];

  Color primary = Color.fromARGB(255, 220, 238, 245);

  @override
  @override
  Widget build(BuildContext context) {
    Logincontroller controller = Get.find();
    themeController = Get.find<ThemeController>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemes().lightheme,
      themeMode: themeController.themeMode,
      home: Scaffold(
        backgroundColor: Color(0xFFEDF3FB),
        body: Stack(
          children: [
            Container(child: _pages[_currentIndex]),
            Align(
              alignment: Alignment.bottomCenter,
              child: _navBar(),
            )
          ],
        ),
        extendBody: true,
      ),
    );
  }

  Widget _navBar() {
    return Container(
      height: 70,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(30)),
          color: Color(0xffa69cfc),
          boxShadow: [
            BoxShadow(
                color: const Color.fromARGB(77, 0, 0, 0),
                spreadRadius: 0.5,
                blurRadius: 20)
          ]),
      margin: const EdgeInsets.only(bottom: 10, right: 24, left: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: navIcons.map((icon) {
          int index = navIcons.indexOf(icon);
          bool isSelected = index == _currentIndex;
          return Material(
            shadowColor: Colors.transparent,
            color: Colors.transparent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                    onPressed: () {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    icon: Icon(
                      _currentIndex == index ? icon.selected : icon.unSelected,
                      color: isSelected ? Colors.white : Color(0xFFC8C4E6),
                    )),
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: _currentIndex == index
                        ? Colors.white
                        : Color(0xffa69cfc),
                  ),
                )
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
