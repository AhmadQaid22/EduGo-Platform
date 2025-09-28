import 'package:flutter/material.dart';
import 'package:flutter_application_29/onBourding.dart';

class SplashScreenWidget extends StatefulWidget {
  const SplashScreenWidget({super.key});

  @override
  State<SplashScreenWidget> createState() => _SplashScreenWidgetState();
}

class _SplashScreenWidgetState extends State<SplashScreenWidget> {
  // دالة لتحميل جميع الصور المطلوبة
  Future<List<String>> _preloadImages() async {
    // قائمة بمسارات الصور التي يجب تحميلها
    final List<String> imagePaths = [
      'images/Bourd1.png',
      'images/Bourd2.png',
      'images/Bourd3.png',
    ];

    // حلقة لتمرير كل صورة إلى دالة precacheImage
    for (String path in imagePaths) {
      await precacheImage(AssetImage(path), context);
    }
    return imagePaths;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<String>>(
        future: _preloadImages(),
        builder: (BuildContext context, AsyncSnapshot<List<String>> snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            // إذا انتهى التحميل، انتقل إلى الصفحة الرئيسية ومرر البيانات
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => OnBourding(imagePaths: snapshot.data!,),
                ),
              );
            });
            // العودة بـ Container فارغ لتجنب أي أخطاء أثناء الانتقال
            return Container();
          }

          // إذا كان التحميل جارياً، اعرض مؤشر التحميل
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}