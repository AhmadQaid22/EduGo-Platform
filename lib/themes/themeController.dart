import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  // اسم المفتاح الذي سيتم استخدامه لحفظ حالة الثيم في الذاكرة المحلية
  final box = GetStorage();
  final key = 'isDarkMode';

  // متغير قابل للمراقبة (Observable) لتخزين حالة الوضع الليلي
  // 'var' يقوم بتحديد نوع المتغير تلقائيا
  var isDarkMode = false.obs;
  bool get isDark => box.read(key) ?? false;

  @override
  void onInit() {
    super.onInit();
    // استعادة حالة الثيم المحفوظة عند تهيئة التطبيق
    isDarkMode.value = box.read(key) ?? false;
  }

  ThemeMode get themeMode => isDark ? ThemeMode.dark : ThemeMode.light;

  // دالة لتبديل حالة الثيم بين الفاتح والداكن
  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    // تحديث الثيم الحالي للتطبيق
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
    // حفظ الحالة الجديدة في الذاكرة المحلية
    box.write(key, isDarkMode.value);
    update();
  }

  // دوال للحصول على الثيم الحالي
  ThemeData get lightTheme => ThemeData(
      brightness: Brightness.light,
      colorScheme: ColorScheme.light(
        surface: const Color.fromRGBO(238, 238, 238, 1),
        primary: Colors.white,
        primaryFixed: Colors.black,
        secondaryFixed: Colors.grey,
      ));

  ThemeData get darkTheme => ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme: ColorScheme.dark(
          surface: const Color(0xFF000000),
          primary: Color(0xff1a1a1a),
          secondary: Color(0xFF333333))

      // scaffoldBackgroundColor: Colors.
      );
}
