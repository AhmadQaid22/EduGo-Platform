import 'package:flutter/material.dart';
import 'package:flutter_application_29/providers/LoginController.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:icons_plus/icons_plus.dart';

class Pr extends StatelessWidget {
  const Pr({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'واجهة ملف شخصي',
      home: ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  Logincontroller controller = Get.find();
  ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {

    final loginController = controller;
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return GetBuilder<ThemeController>(builder: (controller) {
          bool isDark = controller.isDark;
      return Scaffold(
        backgroundColor: isDark ? Colors.black : Colors.grey[200],
        appBar: AppBar(
          title: Text("Profile",
              style: TextStyle(
                  fontFamily: "IBM",
                  fontSize: 20,
                  color: isDark ? Colors.white : Colors.black)),
          backgroundColor: isDark ? Colors.black : Colors.grey[200],
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(50))),
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.orange.shade100,
                  child: Image.asset(
                    "images/e.jpg",
                    width: 60,
                    height: 60,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Text(
                'Hello ${GetStorage().read("userName").toString().toUpperCase()}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              Text(
                "${GetStorage().read("userType")}",
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
              ),
              const SizedBox(height: 10),
              // بطاقات الإحصائيات
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  StatisticCard(
                    label: 'الوقت الإجمالي',
                    value: '120m',
                    color: Color(0xFFFFF7E6), // لون أصفر فاتح
                    textColor: Color(0xFFF2C94C), // لون نص أصفر
                  ),
                  StatisticCard(
                    label: 'تدريبات يومية',
                    value: '10',
                    color: Color(0xFFE6F7FF), // لون أزرق فاتح
                    textColor: Color(0xFF2F80ED), // لون نص أزرق
                  ),
                  StatisticCard(
                    label: 'متوسط الوقت',
                    value: '12m',
                    color: Color(0xFFE6FFFA), // لون أخضر فاتح
                    textColor: Color(0xFF27AE60), // لون نص أخضر
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // قائمة خيارات الملف الشخصي
              ProfileOption(
                icon: OctIcons.person,
                text: 'المعلومات الشخصية',
                onTap: "/personalInfo",
              ),
              ProfileOption(
                icon: MingCute.star_line,
                text: 'Interests',
                onTap: "",
              ),
              ProfileOption(
                icon: MingCute.bookmark_line,
                text: 'Saved and bookmarks',
                onTap: "/saved",
              ),
              ProfileOption(
                icon: MingCute.settings_3_line,
                text: 'Setting',
                onTap: "/setting",
              ),
              ProfileOption(
                icon: MingCute.document_line,
                text: 'Privacy policy',
                onTap: "/privacy",
              ),
              ProfileOption(
                icon: MingCute.question_line,
                text: 'Help',
                onTap: "",
              ),
              // const SizedBox(height: 10),
              // زر تسجيل الخروج
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  style: ButtonStyle(
                      overlayColor: WidgetStatePropertyAll(
                          Color.fromARGB(255, 255, 207, 207)),
                      backgroundColor: WidgetStatePropertyAll(
                          const Color.fromARGB(255, 255, 230, 230))),
                  onPressed: () {
                    loginController.logOut();
                  },
                  child: const Text(
                    'تسجيل الخروج',
                    style: TextStyle(
                      color: Color(0xFFED2F2F),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              // const SizedBox(height: 20),
            ],
          ),
        ),
      );
    });
  }
}

// بطاقة إحصائية قابلة لإعادة الاستخدام
class StatisticCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final Color textColor;

  const StatisticCard({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width:
          MediaQuery.of(context).size.width / 3 - 30, // حساب العرض لثلاث بطاقات
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15), // حواف دائرية
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: textColor.withOpacity(0.7), // نص أغمق قليلاً
            ),
          ),
        ],
      ),
    );
  }
}

// خيار الملف الشخصي القابل لإعادة الاستخدام
class ProfileOption extends StatelessWidget {
  final IconData icon;
  final String text;
  final String onTap;

  ProfileOption({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
  });

  ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    final theme = themeController.isDark
        ? AppThemes().darkTheme.colorScheme
        : AppThemes().lightheme.colorScheme;
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: ElevatedButton(
        style: ButtonStyle(
            overlayColor: WidgetStatePropertyAll(themeController.isDark
                ? AppThemes().darkTheme.colorScheme.surface
                : Colors.grey[200]),
            elevation: WidgetStatePropertyAll(0),
            backgroundColor: WidgetStatePropertyAll(
                themeController.isDark ? theme.secondary : Colors.white)),
        onPressed: () {
          Get.toNamed(onTap);
        },
        child: Container(
          height: 60,
          decoration: BoxDecoration(
              // color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(15))),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            textDirection: TextDirection.rtl,
            children: [
              Row(
                textDirection: TextDirection.rtl,
                children: [
                  Icon(icon,
                      color: themeController.isDark
                          ? Colors.white
                          : Colors.black54,
                      size: 24),
                  const SizedBox(width: 15),
                  Text(
                    text,
                    style: TextStyle(
                      fontFamily: "IBM",
                      fontSize: 16,
                      color: themeController.isDark
                          ? Colors.white
                          : Colors.black87,
                    ),
                  ),
                ],
              ),
              Icon(MingCute.left_line,
                  color: themeController.isDark ? Colors.white : Colors.black26,
                  size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
