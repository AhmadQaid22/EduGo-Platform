import 'package:flutter/material.dart';
import 'dart:async';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final List<FocusNode> _focusNodes =
      List.generate(4, (_) => FocusNode()); // 4 خانات للرمز
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  int _secondsRemaining = 10;

  @override
  void initState() {
    super.initState();
    // startTimer();
  }

  Timer? _timer;

void startTimer() {
  _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
    if (_secondsRemaining == 0) {
      timer.cancel();
    } else {
      setState(() {
        _secondsRemaining--;
      });
    }
  });
}

  Widget buildCodeBox(int index) {
    return Container(
      color: Colors.white,
      width: 70,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        decoration: const InputDecoration(
          counterText: '',
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white ),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 3) {
            FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
          }
        },
      ),
    );
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: const Color(0xFFF8F8F8),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () {
                    // رجوع للخلف
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.arrow_back_ios_new),
                ),
                const SizedBox(height: 30),
                const Text(
                  'Verification',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text.rich(
                  TextSpan(
                    text: 'We sent you a verification code to your email ',
                    children: [
                      TextSpan(
                        text: 'plabonux@gmail.com',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) => buildCodeBox(index)),
                ),
                const SizedBox(height: 20),
                // Center(
                //   child: Text(
                //     'Send in:  ${_secondsRemaining}s',
                //     style: const TextStyle(fontWeight: FontWeight.bold),
                //   ),
                // ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      // تحقق من الرمز
                      final code =
                          _controllers.map((e) => e.text).join();
                      print('Entered code: $code');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5E2EFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Verify',
                      style: TextStyle(fontSize: 16 ,color: Colors.white),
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
