import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io'; // لاستخدام File
import 'package:video_player/video_player.dart'; // لإضافة مشغل الفيديو

class VideoPickerScreen extends StatefulWidget {
  const VideoPickerScreen({super.key});

  @override
  State<VideoPickerScreen> createState() => _VideoPickerScreenState();
}

class _VideoPickerScreenState extends State<VideoPickerScreen> {
  XFile? _pickedVideo; // لتخزين الفيديو المختارة (استخدم XFile للفيديو)
  VideoPlayerController? _videoPlayerController; // للتحكم في تشغيل الفيديو

  Future<void> _pickVideoFromGallery() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickVideo(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _pickedVideo = pickedFile;
      });
      _initializeVideoPlayer(); // تهيئة مشغل الفيديو بعد اختيار الفيديو
    } else {
      print('لم يتم اختيار أي فيديو.');
    }
  }

  Future<void> _initializeVideoPlayer() async {
    if (_pickedVideo != null) {
      _videoPlayerController = VideoPlayerController.file(File(_pickedVideo!.path))
        ..initialize().then((_) {
          setState(() {}); // تحديث الواجهة بعد التهيئة
        });
    }
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose(); // تحرير موارد مشغل الفيديو عند إغلاق الشاشة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('اختيار فيديو من الاستوديو'),
        ),
        body: Center(
          child: Column(
            
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              _pickedVideo != null && _videoPlayerController != null && _videoPlayerController!.value.isInitialized
                  ? Container(
                    height: 300,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15))
                    ),
                    clipBehavior: Clip.antiAlias,
      
                    child: VideoPlayer(_videoPlayerController!))
                  : const Text('لم يتم اختيار فيديو بعد.'),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: _pickVideoFromGallery,
                    child: const Text('اختيار فيديو من الاستوديو'),
                  ),
                  if (_pickedVideo != null && _videoPlayerController != null && _videoPlayerController!.value.isInitialized)
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: FloatingActionButton(
                        onPressed: () {
                          setState(() {
                            _videoPlayerController!.value.isPlaying
                                ? _videoPlayerController!.pause()
                                : _videoPlayerController!.play();
                          });
                        },
                        child: Icon(
                          _videoPlayerController!.value.isPlaying ? Icons.pause : Icons.play_arrow,
                        ),
                      ),
                    ),
                ],
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}