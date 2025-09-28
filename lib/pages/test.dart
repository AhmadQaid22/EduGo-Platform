import 'package:flutter/material.dart';

class Test extends StatefulWidget {
  const Test({super.key});

  @override
  State<Test> createState() => _TestState();
}

List<T> lista = [
  T(title: "asdsa"),
  T(title: "asdsa"),
  T(title: "asdsa"),
  T(title: "asdsa"),
  T(title: "asdsa"),
  T(title: "asdsa"),
];

class _TestState extends State<Test> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: lista.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              onTap: () {
                setState(() {
                  lista[index].change();
                });
              },
              title: Text(lista[index].title),
            ),
          );
        },
      ),
    );
  }
}

class T {
  String title;
  T({required this.title});

  change() {
    this.title = "Ahmad";
  }
}
