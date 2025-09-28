import 'package:flutter/material.dart';



// الويدجت الرئيسي للتطبيق
class QuizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // إزالة شريط Debug
      debugShowCheckedModeBanner: false,
      // تعيين الاتجاه من اليمين لليسار للعربية
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          appBar: AppBar(
            title: Text('تطبيق اختبارات سريعة'),
            backgroundColor: Colors.teal, // تغيير لون شريط العنوان
          ),
          body: QuizScreen(), // عرض شاشة الاختبار
        ),
      ),
      theme: ThemeData(
        primarySwatch: Colors.teal, // تغيير اللون الأساسي للتطبيق
        fontFamily: 'Cairo', // يمكنك استخدام خط عربي مناسب إذا أضفته للمشروع
      ),
    );
  }
}

// الويدجت المسؤول عن عرض شاشة الاختبار (StatefulWidget لإدارة الحالة)
class QuizScreen extends StatefulWidget {
  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // قائمة الأسئلة والأجوبة
  // كل عنصر في القائمة هو Map يمثل سؤالاً
  final List<Map<String, Object>> _questions = const [
    {
      'questionText': 'ما هي عاصمة المملكة العربية السعودية؟',
      'answers': [
        {'text': 'جدة', 'score': 0},
        {'text': 'الرياض', 'score': 1},
        {'text': 'الدمام', 'score': 0},
        {'text': 'مكة المكرمة', 'score': 0},
      ],
    },
    {
      'questionText': 'ما هي اللغة الرسمية في البرازيل؟',
      'answers': [
        {'text': 'الإسبانية', 'score': 0},
        {'text': 'الإنجليزية', 'score': 0},
        {'text': 'البرتغالية', 'score': 1},
        {'text': 'الفرنسية', 'score': 0},
      ],
    },
    {
      'questionText': 'كم عدد القارات في العالم؟',
      'answers': [
        {'text': '5', 'score': 0},
        {'text': '6', 'score': 0},
        {'text': '7', 'score': 1},
        {'text': '8', 'score': 0},
      ],
    },
     {
      'questionText': 'ما هو أطول نهر في العالم؟',
      'answers': [
        {'text': 'نهر الأمازون', 'score': 0}, // يعتبر الأطول حسب بعض القياسات الحديثة
        {'text': 'نهر النيل', 'score': 1},   // يعتبر الأطول تقليديًا
        {'text': 'نهر المسيسيبي', 'score': 0},
        {'text': 'نهر يانغتسي', 'score': 0},
      ],
    },
  ];

  // متغير لتتبع السؤال الحالي
  int _questionIndex = 0;
  // متغير لتتبع النتيجة الإجمالية
  int _totalScore = 0;

  // دالة لإعادة تعيين الاختبار
  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _totalScore = 0;
    });
  }

  // دالة يتم استدعاؤها عند اختيار إجابة
  void _answerQuestion(int score) {
    // زيادة النتيجة بناءً على الإجابة المختارة
    _totalScore += score;

    // الانتقال إلى السؤال التالي
    setState(() {
      _questionIndex = _questionIndex + 1;
    });

    // طباعة فهرس السؤال الحالي (للتصحيح)
    print(_questionIndex);
    // طباعة النتيجة (للتصحيح)
    if (score > 0) {
       print('إجابة صحيحة!');
    } else {
       print('إجابة خاطئة!');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center( // توسيط المحتوى
      child: Padding(
        padding: const EdgeInsets.all(20.0), // إضافة هوامش حول المحتوى
        child: _questionIndex < _questions.length
            ? Quiz( // عرض الأسئلة إذا لم ينته الاختبار
                answerQuestion: _answerQuestion,
                questionIndex: _questionIndex,
                questions: _questions,
              )
            : Result(_totalScore, _resetQuiz), // عرض النتيجة عند انتهاء الاختبار
      ),
    );
  }
}

// ويدجت لعرض السؤال وخيارات الإجابة
class Quiz extends StatelessWidget {
  final List<Map<String, Object>> questions;
  final int questionIndex;
  final Function(int) answerQuestion; // تغيير النوع إلى Function(int)

  Quiz({
    required this.questions,
    required this.answerQuestion,
    required this.questionIndex,
  });

  @override
  Widget build(BuildContext context) {
    // استخراج بيانات السؤال الحالي
    final questionData = questions[questionIndex];
    final questionText = questionData['questionText'] as String;
    final answers = questionData['answers'] as List<Map<String, Object>>;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center, // توسيط العناصر عمودياً
      crossAxisAlignment: CrossAxisAlignment.stretch, // تمديد العناصر أفقياً
      children: [
        // عرض نص السؤال
        Text(
          questionText,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold), // تكبير حجم الخط
          textAlign: TextAlign.center, // توسيط النص
        ),
        SizedBox(height: 20), // مسافة بين السؤال والأزرار
        // عرض أزرار الإجابات
        ...(answers).map((answer) {
          return Container(
             margin: EdgeInsets.symmetric(vertical: 5.0), // إضافة هامش رأسي بين الأزرار
             child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                 padding: EdgeInsets.symmetric(vertical: 15.0), // زيادة الحشو الداخلي للزر
                 textStyle: TextStyle(fontSize: 18), // تكبير خط الزر
                 shape: RoundedRectangleBorder( // جعل حواف الزر دائرية
                    borderRadius: BorderRadius.circular(10.0),
                 ),
              ),
              child: Text(answer['text'] as String),
              onPressed: () => answerQuestion(answer['score'] as int), // استدعاء الدالة عند الضغط
            ),
          );
        }).toList(), // تحويل نتيجة map إلى List<Widget>
      ],
    );
  }
}

// ويدجت لعرض النتيجة النهائية وزر إعادة البدء
class Result extends StatelessWidget {
  final int resultScore;
  final VoidCallback resetHandler; // دالة لإعادة تعيين الاختبار

  Result(this.resultScore, this.resetHandler);

  // دالة للحصول على عبارة النتيجة بناءً على الدرجة
  String get resultPhrase {
    String resultText;
    if (resultScore <= 1) {
      resultText = 'تحتاج إلى مراجعة معلوماتك!';
    } else if (resultScore <= 3) {
      resultText = 'جيد جداً!';
    } else {
      resultText = 'ممتاز! أنت رائع!';
    }
    return resultText;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          // عرض عبارة النتيجة
          Text(
            resultPhrase,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal), // تنسيق النص
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10), // مسافة
          // عرض النتيجة الرقمية
           Text(
            'نتيجتك هي: $resultScore',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30), // مسافة أكبر
          // زر لإعادة الاختبار
          TextButton(
            child: Text(
              'إعادة الاختبار',
               style: TextStyle(fontSize: 18, color: Colors.white), // تنسيق نص الزر
            ),
            style: TextButton.styleFrom(
              backgroundColor: Colors.orangeAccent, // لون خلفية الزر
              padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15), // حشو الزر
               shape: RoundedRectangleBorder( // جعل حواف الزر دائرية
                    borderRadius: BorderRadius.circular(10.0),
                 ),
            ),
            onPressed: resetHandler, // استدعاء دالة إعادة التعيين عند الضغط
          ),
        ],
      ),
    );
  }
}
