import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import 'package:provider/provider.dart';

void main() {
  // تم تبسيط دالة main لتشغيل الويدجت الرئيسي مباشرة
  runApp(const VideoAnalyzerApp());
}

// --- الواجهة الرئيسية للتطبيق ---
class VideoAnalyzerApp extends StatelessWidget {
  const VideoAnalyzerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // **الحل: توفير الـ Provider هنا ليغلف MaterialApp**
    // هذا يضمن أن جميع الصفحات (Routes) التي ينشئها MaterialApp يمكنها الوصول إلى Notifier
    return ChangeNotifierProvider(
      create: (context) => VideoAnalysisNotifier(),
      child: MaterialApp(
        title: 'محلل الفيديو للدروس',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          fontFamily: 'Cairo', // تأكد من إضافة خط Cairo لمشروعك
          textTheme: const TextTheme(
            bodyMedium: TextStyle(fontSize: 16, height: 1.5),
            titleLarge: TextStyle(fontWeight: FontWeight.bold),
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.blue[700],
            foregroundColor: Colors.white,
          )
        ),
        debugShowCheckedModeBanner: false,
        // استخدام builder لتطبيق اتجاه النص على مستوى التطبيق بشكل صحيح
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          );
        },
        home: const HomePag(),
      ),
    );
  }
}


// --- ViewModel / Notifier لإدارة الحالة ---
class VideoAnalysisNotifier extends ChangeNotifier {
  File? _videoFile;
  VideoPlayerController? _videoController;
  bool _isLoading = false;
  String? _explanation;
  List<QuizQuestion> _questions = [];
  String? _errorMessage;

  File? get videoFile => _videoFile;
  VideoPlayerController? get videoController => _videoController;
  bool get isLoading => _isLoading;
  String? get explanation => _explanation;
  List<QuizQuestion> get questions => _questions;
  String? get errorMessage => _errorMessage;

  Future<void> pickVideo() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickVideo(source: ImageSource.gallery);

    if (pickedFile != null) {
      _videoFile = File(pickedFile.path);
      // عند اختيار فيديو جديد، تخلص من المتحكم القديم وأنشئ واحدًا جديدًا
      await _videoController?.dispose();
      _videoController = VideoPlayerController.file(_videoFile!)
        ..initialize().then((_) {
          notifyListeners(); // تحديث الواجهة بعد تهيئة الفيديو
        });
      _resetResults();
    }
  }

  void _resetResults() {
    _explanation = null;
    _questions = [];
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> analyzeVideo() async {
    if (_videoFile == null) {
      _errorMessage = "الرجاء اختيار ملف فيديو أولاً.";
      notifyListeners();
      return;
    }

    _isLoading = true;
    _resetResults();
    notifyListeners();

    try {
      final videoBytes = await _videoFile!.readAsBytes();
      final base64Video = base64Encode(videoBytes);
      final mimeType = _getMimeType(_videoFile!.path);

      await _callGeminiAPI(base64Video, mimeType);
    } catch (e) {
      _errorMessage = "حدث خطأ أثناء التحليل: ${e.toString()}";
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  String _getMimeType(String path) {
    final extension = path.split('.').last.toLowerCase();
    switch (extension) {
      case 'mp4':
        return 'video/mp4';
      case 'mov':
        return 'video/quicktime';
      case 'avi':
        return 'video/x-msvideo';
      default:
        return 'video/mp4'; // افتراضي
    }
  }

  Future<void> _callGeminiAPI(String videoBase64, String mimeType) async {
    const apiKey = ""; // سيتم توفير المفتاح من خلال البيئة
    final apiUrl = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey');

    const prompt = '''
    أنت مساعد ذكاء اصطناعي متخصص في تحليل محتوى الفيديو التعليمي. مهمتك هي مشاهدة الفيديو التالي، ثم:
    1. كتابة شرح مفصل للدرس المقدم في الفيديو، بأسلوب واضح ومناسب للطلاب.
    2. إنشاء ثلاثة أسئلة اختيار من متعدد حول المعلومات الرئيسية في الدرس. يجب أن يكون لكل سؤال أربعة خيارات، مع تحديد الإجابة الصحيحة.
    ''';

    final payload = {
      "contents": [
        {
          "parts": [
            {"text": prompt},
            {
              "inlineData": {
                "mimeType": mimeType,
                "data": videoBase64,
              }
            }
          ]
        }
      ],
      "generationConfig": {
        "responseMimeType": "application/json",
        "responseSchema": {
          "type": "OBJECT",
          "properties": {
            "explanation": {"type": "STRING", "description": "شرح مفصل للدرس"},
            "questions": {
              "type": "ARRAY",
              "description": "قائمة أسئلة الاختيار من متعدد",
              "items": {
                "type": "OBJECT",
                "properties": {
                  "question": {"type": "STRING", "description": "نص السؤال"},
                  "options": {
                    "type": "ARRAY",
                    "description": "قائمة الخيارات الأربعة",
                    "items": {"type": "STRING"}
                  },
                  "correctAnswerIndex": {"type": "INTEGER", "description": "فهرس الإجابة الصحيحة (0-3)"}
                },
                "required": ["question", "options", "correctAnswerIndex"]
              }
            }
          },
          "required": ["explanation", "questions"]
        }
      }
    };

    final response = await http.post(
      apiUrl,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(payload),
    );

    if (response.statusCode == 200) {
      final result = json.decode(response.body);
      final content = result['candidates'][0]['content']['parts'][0]['text'];
      final parsedJson = json.decode(content);

      _explanation = parsedJson['explanation'];
      _questions = (parsedJson['questions'] as List)
          .map((q) => QuizQuestion.fromJson(q))
          .toList();
    } else {
      final errorBody = json.decode(response.body);
      throw Exception('فشل في استدعاء الـ API: ${errorBody['error']['message']}');
    }
  }
  
  // من المهم التخلص من المتحكم عند عدم الحاجة إليه
  void clearVideo() {
    _videoController?.dispose();
    _videoController = null;
    _videoFile = null;
    _resetResults();
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }
}

// --- نماذج البيانات ---
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });

  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    return QuizQuestion(
      question: json['question'],
      options: List<String>.from(json['options']),
      correctAnswerIndex: json['correctAnswerIndex'],
    );
  }
}


// --- **جديد: الصفحة الرئيسية** ---
class HomePag extends StatelessWidget {
  const HomePag({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الصفحة الرئيسية'),
      ),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.video_chat_outlined),
          label: const Text('الانتقال إلى محلل الدروس'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            textStyle: const TextStyle(fontSize: 18, fontFamily: 'Cairo'),
          ),
          onPressed: () {
            // التنقل إلى شاشة محلل الفيديو
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const VideoAnalyzerScreen()),
            );
          },
        ),
      ),
    );
  }
}


// --- شاشة محلل الفيديو (الآن صفحة جانبية) ---
class VideoAnalyzerScreen extends StatefulWidget {
  const VideoAnalyzerScreen({super.key});

  @override
  State<VideoAnalyzerScreen> createState() => _VideoAnalyzerScreenState();
}

class _VideoAnalyzerScreenState extends State<VideoAnalyzerScreen> {
  
  @override
  void deactivate() {
    // مسح الفيديو والنتائج عند مغادرة الصفحة
    // هذا يضمن أن الصفحة تكون نظيفة عند العودة إليها مرة أخرى
    Provider.of<VideoAnalysisNotifier>(context, listen: false).clearVideo();
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('محلل الفيديو للدروس'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<VideoAnalysisNotifier>(
          builder: (context, notifier, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // زر اختيار الفيديو
                ElevatedButton.icon(
                  onPressed: () => notifier.pickVideo(),
                  icon: const Icon(Icons.video_library),
                  label: const Text('اختر فيديو من المعرض'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    textStyle: const TextStyle(fontSize: 18, fontFamily: 'Cairo'),
                  ),
                ),
                const SizedBox(height: 20),

                // عرض الفيديو المختار
                if (notifier.videoController != null && notifier.videoController!.value.isInitialized)
                  _VideoPreview(controller: notifier.videoController!),
                
                const SizedBox(height: 20),
                
                // زر التحليل
                if (notifier.videoFile != null)
                  ElevatedButton.icon(
                    onPressed: notifier.isLoading ? null : () => notifier.analyzeVideo(),
                    icon: const Icon(Icons.analytics_outlined),
                    label: const Text('ابدأ تحليل الدرس'),
                     style: ElevatedButton.styleFrom(
                       backgroundColor: Colors.green[600],
                       foregroundColor: Colors.white,
                       padding: const EdgeInsets.symmetric(vertical: 12),
                       textStyle: const TextStyle(fontSize: 18, fontFamily: 'Cairo'),
                     ),
                  ),

                const SizedBox(height: 20),
                
                // عرض مؤشر التحميل أو النتائج
                if (notifier.isLoading)
                  const Center(child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: CircularProgressIndicator(),
                  )),
                
                if (notifier.errorMessage != null)
                  Text(
                    notifier.errorMessage!,
                    style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),

                if (notifier.explanation != null)
                  _ResultsDisplay(
                    explanation: notifier.explanation!,
                    questions: notifier.questions,
                  ),
                  Text("${notifier._videoFile?.length()}")
              ],
            );
          },
        ),
      ),
    );
  }
}

// --- ودجت عرض الفيديو ---
class _VideoPreview extends StatelessWidget {
  final VideoPlayerController controller;
  const _VideoPreview({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      child: AspectRatio(
        aspectRatio: controller.value.aspectRatio,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            VideoPlayer(controller),
            VideoProgressIndicator(controller, allowScrubbing: true),
            _PlayPauseOverlay(controller: controller),
          ],
        ),
      ),
    );
  }
}

// ودجت لإضافة زر التشغيل/الإيقاف فوق الفيديو
class _PlayPauseOverlay extends StatefulWidget {
  final VideoPlayerController controller;
  const _PlayPauseOverlay({required this.controller});

  @override
  __PlayPauseOverlayState createState() => __PlayPauseOverlayState();
}

class __PlayPauseOverlayState extends State<_PlayPauseOverlay> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: () {
          setState(() {
            widget.controller.value.isPlaying
                ? widget.controller.pause()
                : widget.controller.play();
          });
        },
        child: Container(
          color: Colors.transparent,
          child: Center(
            child: AnimatedOpacity(
              opacity: widget.controller.value.isPlaying ? 0.0 : 1.0,
              duration: const Duration(milliseconds: 300),
              child: const Icon(Icons.play_arrow, color: Colors.white, size: 80.0),
            ),
          ),
        ),
      ),
    );
  }
}


// --- ودجت عرض النتائج ---
class _ResultsDisplay extends StatelessWidget {
  final String explanation;
  final List<QuizQuestion> questions;

  const _ResultsDisplay({required this.explanation, required this.questions});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('شرح الدرس', Icons.description_outlined),
        Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(explanation, style: Theme.of(context).textTheme.bodyMedium),
          ),
        ),
        const SizedBox(height: 24),
        _buildSectionTitle('اختبر فهمك', Icons.quiz_outlined),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: questions.length,
          itemBuilder: (context, index) {
            return _QuizQuestionCard(question: questions[index], questionNumber: index + 1);
          },
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue[700]),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue[800]),
          ),
        ],
      ),
    );
  }
}

// --- ودجت عرض سؤال واحد ---
class _QuizQuestionCard extends StatefulWidget {
  final QuizQuestion question;
  final int questionNumber;

  const _QuizQuestionCard({required this.question, required this.questionNumber});

  @override
  __QuizQuestionCardState createState() => __QuizQuestionCardState();
}

class __QuizQuestionCardState extends State<_QuizQuestionCard> {
  int? _selectedOptionIndex;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${widget.questionNumber}. ${widget.question.question}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...List.generate(widget.question.options.length, (index) {
              return RadioListTile<int>(
                title: Text(widget.question.options[index]),
                value: index,
                groupValue: _selectedOptionIndex,
                onChanged: (value) {
                  setState(() {
                    _selectedOptionIndex = value;
                  });
                },
                activeColor: _getOptionColor(index),
                // تغيير لون الخيار الخاطئ إذا تم اختياره
                tileColor: _getTileColor(index),
              );
            }),
          ],
        ),
      ),
    );
  }

  Color? _getTileColor(int index) {
    if (_selectedOptionIndex == null) return null;
    if (index == _selectedOptionIndex && index != widget.question.correctAnswerIndex) {
      return Colors.red.withOpacity(0.1);
    }
    if (index == widget.question.correctAnswerIndex) {
      return Colors.green.withOpacity(0.1);
    }
    return null;
  }

  Color _getOptionColor(int index) {
    if (_selectedOptionIndex == null) {
      return Colors.blue; // اللون الافتراضي
    }
    if (index == widget.question.correctAnswerIndex) {
      return Colors.green; // الإجابة الصحيحة
    }
    if (index == _selectedOptionIndex) {
      return Colors.red; // الإجابة الخاطئة المختارة
    }
    return Colors.grey; // الخيارات الأخرى
  }
}
