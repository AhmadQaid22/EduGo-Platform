import 'package:flutter/material.dart';

class App3 extends StatefulWidget {
  const App3({super.key});

  @override
  State<App3> createState() => _App3State();
}

class _App3State extends State<App3> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leadingWidth: 30,
          centerTitle: false,
          leading: Container(
            padding: EdgeInsets.only(left: 16),
            
            child: Icon(Icons.auto_graph_outlined),
          ) ,
          title: const Text('TabBar Sample'),
          bottom: const TabBar(
            tabs: <Widget>[
              Tab(icon: Icon(Icons.cloud_outlined)),
              Tab(icon: Icon(Icons.beach_access_sharp)),
              Tab(icon: Icon(Icons.brightness_5_sharp)),
            ],
          ),
        ),
        body: Container(
          color: Colors.amber,
          height: 200,
          child: const TabBarView(
            children: <Widget>[
              Center(child: Text("It's cloudy here")),
              Center(child: Text("It's rainy here")),
              Center(child: Text("It's sunny here")),
            ],
          ),
        ),
      ),
    );
  }
}