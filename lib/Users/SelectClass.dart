import 'package:flutter/material.dart';


class SelectClassScreen extends StatefulWidget {
  const SelectClassScreen({super.key});

  @override
  State<SelectClassScreen> createState() => _SelectClassScreenState();
}

class _SelectClassScreenState extends State<SelectClassScreen> {
  int? selectedClass = 11;

  final List<Map<String, dynamic>> classes = [
    {'label': '9th', 'number': 9},
    {'label': '10th', 'number': 10},
    {'label': '11th', 'number': 11},
    {'label': '12th', 'number': 12},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFFF8F8F8),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress bar and Skip
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 180,
                      child: LinearProgressIndicator(
                        value: 0.3,
                        color: Colors.orange,
                        backgroundColor: Colors.grey.shade300,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Skip logic
                      },
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Text(
                  'Select your Class',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Icon(Icons.swipe, color: Colors.orangeAccent, size: 20),
                const SizedBox(height: 20),
                // Class options
                ...classes.map((item) {
                  final int number = item['number'];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedClass = number;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: const Color(0xFF1DA1F2),
                            child: Text(
                              number.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Text(
                            item['label'],
                            style: const TextStyle(fontSize: 18),
                          ),
                          const Spacer(),
                          Radio<int>(
                            value: number,
                            groupValue: selectedClass,
                            onChanged: (value) {
                              setState(() {
                                selectedClass = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // تنفيذ عند الضغط على الزر
                      print('Selected class: $selectedClass');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5E2EFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      "Let's go",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
