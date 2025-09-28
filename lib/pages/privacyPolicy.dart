import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class Privacypolicy extends StatelessWidget {
  const Privacypolicy({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: Icon(MingCute.left_line)),
        centerTitle: true,
        title: Text("Privacy Policy"),
      ),
      body: SafeArea(
          child: ListView(
        padding: EdgeInsets.all(16),
        children: [
          SizedBox(
            height: 10,
          ),
          Text(
            "مقدمة :",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "نحن في EDUGo نحترم خصوصية مستخدمينا ونلتزم بحماية بياناتهم. توضح هذه السياسة كيفية جمع بياناتك واستخدامها وحمايتها عند استخدامك للتطبيق",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "البيانات التي نجمعها :",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "قد نقوم بجمع الأنواع التالية من البيانات:",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "بيانات شخصية: مثل الاسم، البريد الإلكتروني، رقم الهاتف، أو أي معلومات تقدمها لنا عند التسجيل أو استخدام التطبيق.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "كيفية جمع البيانات:",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "من خلال إدخالك المباشر للمعلومات في التطبيق",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "تلقائيًا عبر أدوات التحليلات أو ملفات تعريف الارتباط (Cookies) لتحسين الخدمة.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "استخدام البيانات :",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "نستخدم بياناتك للأغراض التالية:",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "تشغيل وتحسين وظائف التطبيق.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "تخصيص التجربة للمستخدم.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "إرسال إشعارات أو تحديثات (إن سمحت بذلك).",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "معالجة عمليات الدفع (إن وُجدت).",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "الامتثال للمتطلبات القانونية.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "مشاركة البيانات مع أطراف ثالثة :",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "قد نشارك بياناتك مع:",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "مزودي خدمات الدفع.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "خدمات التحليلات (مثل Google Analytics).",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "مزودي خدمات البنية التحتية والخوادم.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "لن نقوم ببيع بياناتك لأي طرف ثالث.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "حماية البيانات :",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "نطبق معايير أمان وحماية متقدمة (مثل التشفير وHTTPS) لضمان أمان بياناتك ومنع الوصول غير المصرح به.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "حقوق المستخدم",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "يحق لك:",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "الوصول إلى بياناتك أو طلب تصحيحها.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "طلب حذف بياناتك من سجلاتنا.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "يمكنك التواصل معنا عبر البريد: [بريدك الإلكتروني].",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "ملفات تعريف الارتباط (Cookies)",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "قد نستخدم ملفات تعريف الارتباط لتحسين أداء التطبيق وتجربة المستخدم.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "التغييرات على هذه السياسة",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "قد نقوم بتحديث هذه السياسة من وقت لآخر. سيتم إشعارك بأي تغييرات جوهرية.",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            "معلومات الاتصال",
            style: TextStyle(
                fontSize: 18, fontFamily: "IBM", fontWeight: FontWeight.bold),
            textDirection: TextDirection.rtl,
          ),
          Text(
            "للاستفسارات أو طلبات الخصوصية، تواصل معنا عبر:",
            style: TextStyle(fontSize: 15, fontFamily: "IBM"),
            textDirection: TextDirection.rtl,
          ),
          SizedBox(
            height: 20,
          ),
        ],
      )),
    );
  }
}
