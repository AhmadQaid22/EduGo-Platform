import 'package:flutter/material.dart';
import 'package:flutter_application_29/Users/tutor/SignUpProcess.dart';
import 'package:flutter_application_29/Users/tutor/tacherLogin.dart';
import 'package:flutter_application_29/courseFechTest.dart';
import 'package:flutter_application_29/main_screen.dart';
import 'package:flutter_application_29/on.dart';
import 'package:flutter_application_29/pages/cp.dart';
import 'package:flutter_application_29/pages/darkModePage.dart';
import 'package:flutter_application_29/pages/home_page.dart';
import 'package:flutter_application_29/pages/personalInfo.dart';
import 'package:flutter_application_29/pages/pr.dart';
import 'package:flutter_application_29/pages/privacyPolicy.dart';
import 'package:flutter_application_29/pages/quize.dart';
import 'package:flutter_application_29/pages/saved_courses_page.dart';
import 'package:flutter_application_29/pages/setting.dart';
import 'package:flutter_application_29/providers/LoginController.dart';
import 'package:flutter_application_29/providers/imageController.dart';
import 'package:flutter_application_29/syncDateServ.dart';
import 'package:flutter_application_29/taskManager.dart';
import 'package:flutter_application_29/testo.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ar', 'ar');
  await GetStorage.init();
  Get.put(Logincontroller());
  Get.put(ThemeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    Logincontroller controller = Get.put(Logincontroller());
    ImageController imageController = Get.put(ImageController());
    ThemeController themeController = Get.find<ThemeController>();

    return GetMaterialApp(
      theme: AppThemes().lightheme,
      darkTheme: AppThemes().darkTheme,
      themeMode: themeController.themeMode,
      debugShowCheckedModeBanner: false,
      initialRoute: (controller.getLoginState() == true) ? "/sync" : "/onBourd",
      getPages: [
        GetPage(
            name: "/mainScreen",
            page: () => MainScreen(imagePaths: ["images/te1.png"])),
        GetPage(name: "/login", page: () => TacherLoginPage()),
        GetPage(
            name: "/homeScreen",
            page: () => HomePage(imagePaths: ["images/te1.png"])),
        GetPage(name: "/dashbourd", page: () => TaskManager()),
        GetPage(name: "/explore", page: () => Cp()),
        GetPage(name: "/profile", page: () => Pr()),
        GetPage(name: "/loginSteps", page: () => MultiStepLogin()),
        GetPage(name: "/saved", page: () => SavedCoursesPage()),
        GetPage(name: "/qz", page: () => QuizApp()),
        GetPage(name: "/personalInfo", page: () => Personalinfo()),
        GetPage(name: "/onBourd", page: () => SplashScreenWidget()),
        GetPage(name: "/setting", page: () => Setting()),
        GetPage(name: "/darkTheme", page: () => Darkmodepage()),
        GetPage(name: "/cpre", page: () => AnimationExample()),
        GetPage(name: "/privacy", page: () => Privacypolicy()),
        GetPage(name: "/sync", page: () => SyncdateServ()),
        GetPage(name: "/gradeFetch", page: () => GradeFetch()),
      ],
    );
  }
}
