import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: AnimationExample(),
    );
  }
}

class AnimationExample extends StatefulWidget {
  @override
  _AnimationExampleState createState() => _AnimationExampleState();
}

class _AnimationExampleState extends State<AnimationExample> {
  double _width = 100;
  double _dx = 0; // الإزاحة الأفقية

  // تنفيذ الأنيميشن بالتسلسل
  Future<void> _runAnimation() async {
    // 1️⃣ زيادة العرض
    setState(() {
      _width += 25;
    });
    await Future.delayed(Duration(milliseconds: 300));

    // 2️⃣ تحريك لليمين
    setState(() {
      _dx += 5;
    });
    await Future.delayed(Duration(milliseconds: 300));

    // 3️⃣ العودة للحجم السابق
    setState(() {
      _width -= 25;
    });
    await Future.delayed(Duration(milliseconds: 300));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تسلسل أنيميشن")),
      body: Center(
        child: Transform.translate(
          offset: Offset(_dx, 0),
          child: AnimatedContainer(
            width: _width,
            height: 100,
            color: Colors.blue,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _runAnimation,
        child: Icon(Icons.play_arrow),
      ),
    );
  }
}