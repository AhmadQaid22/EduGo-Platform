import 'package:flutter/material.dart';
import 'package:flutter_application_29/pages/darkModePage.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:icons_plus/icons_plus.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

ThemeController themeController = Get.find();

class _SettingState extends State<Setting> {
  @override
  Widget build(BuildContext context) {
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return GetBuilder<ThemeController>(builder: (controller) {
      bool isDark = controller.isDark;
      return Scaffold(
        backgroundColor: isDark ? Colors.black : Colors.grey[200],
        appBar: AppBar(
          backgroundColor: isDark ? Colors.black : Colors.grey[200],
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                MingCute.left_line,
                color: themeController.isDark ? Colors.white : Colors.black,
              )),
          centerTitle: true,
          title: Text(
            "Setting",
            style: TextStyle(
                color: themeController.isDark ? Colors.white : Colors.black),
          ),
        ),
        body: SafeArea(
            child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Card(
                color: isDark ? Color(0xFF333333) : Colors.white,
                child: ListTile(
                  onTap: () {},
                  title: Text(
                    "Language",
                    style: TextStyle(
                        fontFamily: "IBM",
                        fontSize: 18,
                        color: isDark ? Colors.white : Colors.black),
                  ),
                ),
              ),
              Card(
                color: isDark ? Color(0xFF333333) : Colors.white,
                child: ListTile(
                  onTap: () {
                    Get.to(() => Darkmodepage());
                  },
                  title: Text(
                    "Dark mode",
                    style: TextStyle(
                        fontFamily: "IBM",
                        fontSize: 18,
                        color: isDark ? Colors.white : Colors.black),
                  ),
                ),
              )
            ],
          ),
        )),
      );
    });
  }
}
