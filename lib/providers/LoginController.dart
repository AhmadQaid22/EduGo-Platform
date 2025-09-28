import 'package:flutter/material.dart';
import 'package:flutter_application_29/Users/tutor/tacherLogin.dart';
import 'package:flutter_application_29/main_screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart';
import 'package:toastification/toastification.dart';
import 'package:uuid/uuid.dart';

GetStorage storage = GetStorage();
String _key = "isLogin";

class Logincontroller extends GetxController {
  void signUp(String email, String password, String userType, String userName,
      BuildContext context) {
    storage.write("userName", userName);
    storage.write("userEmail", email);
    storage.write("password", password);
    storage.write("token", generateUserId());
    // storage.write("userType", userType);

    storage.write(_key, true);
    Get.offAllNamed("/loginSteps");
    toastification.show(
      alignment: Alignment.topCenter,

      type: ToastificationType.success,
      style: ToastificationStyle.flatColored,
      context: context, // optional if you use ToastificationWrapper
      title: Text('Sign in saccussfully'),
      description: Text("begin learning journey"),
      autoCloseDuration: const Duration(seconds: 5),
    );
    print(storage.read("token"));
  }

  void login(String name, String password, BuildContext context) {
    var userEmail = storage.read("userEmail");
    var pass = storage.read("password");
    if (name == userEmail && password == pass) {
      storage.write(_key, true);
      Get.offAllNamed("/mainScreen");
      toastification.show(
        alignment: Alignment.topCenter,
        type: ToastificationType.success,
        style: ToastificationStyle.flatColored,
        context: context, // optional if you use ToastificationWrapper
        title: Text('Sign in saccussfully'),
        autoCloseDuration: const Duration(seconds: 5),
      );
    } else {
      toastification.show(
        type: ToastificationType.error,
        showProgressBar: true,
        style: ToastificationStyle.flatColored,
        context: context, // optional if you use ToastificationWrapper
        title: Text('Failed to Sign in?'),
        description: Text("incorrect emial or password"),
        autoCloseDuration: const Duration(seconds: 5),
      );
    }
  }

  String generateUserId() {
    const uuid = Uuid();
    return uuid.v4(); // توليد UUID عشوائي (الإصدار الرابع)
  }

  void logOut() {
    storage.write(_key, false);
    Get.offAllNamed("/login");
  }

  bool get isLogin => storage.read(_key) ?? false;

  bool getLoginState() {
    if (isLogin) {
      return true;
    } else {
      return false;
    }
  }

  void checkLogin() {
    var isLogin = storage.read("isLogin");
    if (isLogin) {
      Get.offAll(() => MainScreen(imagePaths: ["images/te1.png"]));
    } else {
      Get.offAll(() => TacherLoginPage());
    }
  }
}
