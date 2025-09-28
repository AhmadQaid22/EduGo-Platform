import 'package:flutter/material.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';

class Darkmodepage extends StatefulWidget {
  const Darkmodepage({super.key});

  @override
  State<Darkmodepage> createState() => _DarkmodepageState();
}

ThemeController themeController = Get.find<ThemeController>();
bool checked = false;

class _DarkmodepageState extends State<Darkmodepage> {
  @override
  Widget build(BuildContext context) {
    bool isDark = themeController.isDark;
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return GetBuilder<ThemeController>(builder: (controller) {
      return Scaffold(
        backgroundColor: isDark ? Colors.black : Colors.grey[200],
        appBar: AppBar(
          backgroundColor: isDark ? Colors.black : Colors.grey[200],
          leading: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(
                MingCute.left_line,
                color: themeController.isDark ? Colors.white : Colors.black,
              )),
          centerTitle: true,
          title: Text(
            "Dark mode",
            style: TextStyle(
                color: themeController.isDark ? Colors.white : Colors.black),
          ),
        ),
        body: SafeArea(
            child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                color: themeController.isDark ? theme.secondary : Colors.white,
                child: SwitchListTile(
                  thumbColor: WidgetStatePropertyAll(Colors.amberAccent),
                  title: Text(
                    "Dark mode",
                    style: TextStyle(
                        fontSize: 18,
                        fontFamily: "IBM",
                        color: themeController.isDark
                            ? Colors.white
                            : Colors.black),
                  ),
                  value: checked,
                  onChanged: (value) {
                    setState(() {
                      checked = !checked;
                      themeController.toggleTheme();
                    });
                  },
                ),
              )
            ],
          ),
        )),
      );
    });
  }
}
