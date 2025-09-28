import 'package:flutter/material.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';
import 'package:icons_plus/icons_plus.dart';

class Personalinfo extends StatefulWidget {
  const Personalinfo({super.key});

  @override
  State<Personalinfo> createState() => _PersonalinfoState();
}

class _PersonalinfoState extends State<Personalinfo> {
  @override
  Widget build(BuildContext context) {
    ThemeController themeController = Get.find();
    final theme =
        themeController.isDark ? AppThemes().darkTheme.colorScheme : AppThemes().lightheme.colorScheme;
    bool isDark = themeController.isDark;
    return Scaffold(
      
      appBar: AppBar(
        actions: [IconButton(onPressed: () {}, icon: Icon(MingCute.edit_line))],
        backgroundColor:isDark ? theme.primary : Colors.grey[200],
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(MingCute.left_line)),
      ),
      backgroundColor:isDark ? theme.primary : Colors.grey[200],
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                child: Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                        image:
                            DecorationImage(image: AssetImage("images/e.jpg")),
                        borderRadius: BorderRadius.all(Radius.circular(100))),
                  ),
                ),
              ),
              Text(
                "Name",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: "IBM",
                ),
              ),
              Container(
                alignment: Alignment.centerLeft,
                height: 70,
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color:themeController.isDark ? theme.secondary : Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15))),
                child: Text(
                  GetStorage().read("userName"),
                  style: TextStyle(fontSize: 18, fontFamily: "IBM", color:themeController.isDark ? Colors.white : Colors.black,),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Email",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: "IBM",
                ),
              ),
              Container(
                alignment: Alignment.centerLeft,
                height: 70,
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color: themeController.isDark ? theme.secondary : Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15))),
                child: Text(
                  GetStorage().read("userEmail"),
                  style: TextStyle(
                    color:themeController.isDark ? Colors.white : Colors.black,
                      fontSize: 18,
                      fontFamily: "IBM",
                      fontWeight: FontWeight.normal),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "password",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: "IBM",
                ),
              ),
              Container(
                alignment: Alignment.centerLeft,
                height: 70,
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                    color:themeController.isDark ? theme.secondary : Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(15))),
                child: Text(
                    repeatChar(
                        "*", GetStorage().read("password").toString().length),
                    style: TextStyle(fontSize: 18, fontFamily: "IBM" ,color:themeController.isDark ? Colors.white : Colors.black,)),
              ),
              SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String repeatChar(String char, int times) {
    return char * times;
  }
}
