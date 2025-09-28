import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;

void main() => runApp(VideoSummaryApp());

class VideoSummaryApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: VideoSummaryScreen(),
    );
  }
}

class VideoSummaryScreen extends StatefulWidget {
  @override
  _VideoSummaryScreenState createState() => _VideoSummaryScreenState();
}

class _VideoSummaryScreenState extends State<VideoSummaryScreen> {
  File? _videoFile;
  String _summary = "";
  List<String> _questions = [];
  bool _loading = false;

  Future<void> pickVideo() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result != null) {
      setState(() {
        _videoFile = File(result.files.single.path!);
      });
    }
  }

  Future<void> analyzeVideo() async {
    if (_videoFile == null) return;

    setState(() {
      _loading = true;
      _summary = '';
      _questions = [];
    });

    final request = http.MultipartRequest('POST', Uri.parse('http://<YOUR_BACKEND_URL>/analyze'));
    request.files.add(await http.MultipartFile.fromPath('video', _videoFile!.path));

    final response = await request.send();
    final respStr = await response.stream.bytesToString();
    final data = json.decode(respStr);

    setState(() {
      _summary = data['summary'];
      _questions = List<String>.from(data['questions']);
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تلخيص الفيديو والأسئلة")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(onPressed: pickVideo, child: Text("اختر فيديو")),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _loading ? null : analyzeVideo,
              child: _loading ? CircularProgressIndicator() : Text("ابدأ التحليل"),
            ),
            SizedBox(height: 20),
            _summary.isNotEmpty
                ? Text("📄 التلخيص:\n$_summary", textDirection: TextDirection.rtl)
                : Container(),
            ..._questions.map((q) => Text("❓ $q", textDirection: TextDirection.rtl)).toList(),
          ],
        ),
      ),
    );
  }
}
