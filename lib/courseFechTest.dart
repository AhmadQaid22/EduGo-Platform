import 'package:flutter/material.dart';

class GradeFetch extends StatefulWidget {
  const GradeFetch({super.key});

  @override
  State<GradeFetch> createState() => _GradeFetchState();
}

class _GradeFetchState extends State<GradeFetch> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            appBar: AppBar(
            title: const Text('Fetch Data Example'),
            ),
            body: const Center(
            child: Text('Data will be displayed here'),
            ),
        ),
    );
  }
}