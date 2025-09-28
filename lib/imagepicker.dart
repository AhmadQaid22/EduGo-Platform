import 'package:flutter/material.dart';

class Imagepicker extends StatefulWidget {
  const Imagepicker({super.key});

  @override
  State<Imagepicker> createState() => _ImagepickerState();
}

class _ImagepickerState extends State<Imagepicker> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          MaterialButton(onPressed: () {
            _ImagepickerState();
          } , child: Text("click me"),) 
        ],
      ),
    );
  }

  Future _pisckImageFromGallery() async {
    final returnedImage = Imagepicker().runtimeType;
    print(returnedImage);
  }
}
