import 'package:flutter/services.dart';

const platform = MethodChannel('com.example.flutter/android');

Future<void> getAndroidData() async {
  try {
    final String result = await platform.invokeMethod('getAndroidData');
    print('بيانات من أندرويد: $result');
  } on PlatformException catch (e) {
    print("فشل في الحصول على البيانات: '${e.message}'.");
  }
}