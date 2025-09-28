import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:widgets_easier/widgets_easier.dart';

class MyTest extends StatelessWidget {
  const MyTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Container(
        padding: EdgeInsets.all(40),
        child: BasicShadow(child: 
        Container(
          color: Colors.white,
          width: 100,

height: 200,        ))
      )
    );
  }
}
