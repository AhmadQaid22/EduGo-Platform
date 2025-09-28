import 'package:flutter/material.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:icons_plus/icons_plus.dart';

class Notification extends StatefulWidget {
  const Notification({super.key});

  @override
  State<Notification> createState() => _NotificationState();
}

class _NotificationState extends State<Notification> {
  @override
  Widget build(BuildContext context) {
    ThemeController themeController = Get.find();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(MingCute.left_line)),
        centerTitle: true,
        title: Text("مركز الاشعارات"),
      ),
      body: SafeArea(
          child: Center(
        child: Text(
          "!لا يوجد اشعارات في الوقت الحالي",
          style: TextStyle(
              fontSize: 15,
              fontFamily: "IBM",
              color: themeController.isDark ? Colors.white : Colors.black),
        ),
      )),
    );
  }
}
