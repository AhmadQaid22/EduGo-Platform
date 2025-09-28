import 'package:flutter/material.dart';
import 'package:flutter_application_29/main_screen.dart';
import 'package:flutter_application_29/onBourding.dart';

class SyncdateServ extends StatefulWidget {
  const SyncdateServ({super.key});

  @override
  State<SyncdateServ> createState() => _SplashScreenWidgetState();
}

class _SplashScreenWidgetState extends State<SyncdateServ> {
  // دالة لتحميل جميع الصور المطلوبة
  Future<List<String>> _preloadImages() async {
    // قائمة بمسارات الصور التي يجب تحميلها
    final List<String> imagePaths = ["images/te1.png"];

    // حلقة لتمرير كل صورة إلى دالة precacheImage
    await Future.delayed(Duration(seconds: 3));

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
                  builder: (context) => MainScreen(
                    imagePaths: snapshot.data!,
                  ),
                ),
              );
            });
            return Container();
          }
          return Container(
            width: double.infinity,
            decoration: BoxDecoration(
                color: Color(0xff105A41)
                ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100,
                  height: 100,
                  child: Image.asset("images/sd.png"),
                ),
                SizedBox(height: 20,),
                CircularProgressIndicator()
              ],
            ),
          );
        },
      ),
    );
  }
}
