import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class UserStorageService  extends GetxController{
  final _box = GetStorage(); // يمكنك استخدام اسم box مخصص إذا أردت GetStorage('userData')

  // مفاتيح لتخزين البيانات
  static const String _isLoggedInKey = 'isLoggedIn';
  static const String _userTokenKey = 'userToken';
  static const String _userEmailKey = 'userEmail';
  static const String _userIdKey = 'userId';

  // دالة لحفظ معلومات المستخدم بعد تسجيل الدخول
  Future<void> saveUserCredentials({
    // required String token,
    required String email,
    // required String userId,
  }) async {
    await _box.write(_isLoggedInKey, true);
    // await _box.write(_userTokenKey, token);
    await _box.write(_userEmailKey, email);
    // await _box.write(_userIdKey, userId);
  }

  // دالة لجلب التوكن الخاص بالمستخدم
  String? getUserToken() {
    return _box.read(_userTokenKey);
  }

  // دالة لجلب البريد الإلكتروني للمستخدم
  String? getUserEmail() {
    return _box.read(_userEmailKey);
  }

  // دالة لجلب معرف المستخدم
  String? getUserId() {
    return _box.read(_userIdKey);
  }

  // دالة للتحقق مما إذا كان المستخدم قد سجل دخوله
  bool isLoggedIn() {
    return _box.read(_isLoggedInKey) ?? false;
  }

  // دالة لمسح بيانات المستخدم عند تسجيل الخروج
  Future<void> clearUserCredentials() async {
    await _box.remove(_isLoggedInKey);
    await _box.remove(_userTokenKey);
    await _box.remove(_userEmailKey);
    await _box.remove(_userIdKey);
    // أو يمكنك مسح الـ box بالكامل إذا كان مخصصًا للمستخدم فقط
    // await _box.erase();
  }
}