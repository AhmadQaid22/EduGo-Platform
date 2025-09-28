import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ملاحظة: تم تحويل هذا الملف إلى صفحة فرعية (ويدجت).
// يمكنك الآن استيراد هذا الملف واستخدام `HomeScreen()` كصفحة داخل تطبيقك.
// مثال للاستخدام في تطبيقك:
// Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen()));

class Hm extends StatefulWidget {
  const Hm({super.key});

  @override
  State<Hm> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<Hm> {
  // متغير لتتبع التبويب المحدد حاليًا
  int _selectedTabIndex = 0;
  final List<String> _tabs = ['My Task', 'Projects', 'Notes'];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      // شريط التطبيق العلوي
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FD),
        elevation: 0,
        leading: const Icon( Icons.arrow_back, color: Colors.black),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              // يمكنك استبدالها بصورة المستخدم الفعلية
              backgroundImage: NetworkImage('https://placehold.co/100x100/E2D0C4/000000?text=John'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              // رسالة الترحيب
              Text(
                'Hello, John!',
                style: GoogleFonts.nunitoSans(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Have a nice day!',
                style: GoogleFonts.nunitoSans(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 30),

              // شريط البحث الجديد وزر الفلترة
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey[200], // لون الخلفية الرمادي
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: 'Search',
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          border: InputBorder.none, // إزالة الحواف
                          contentPadding: EdgeInsets.symmetric(vertical: 15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF5063BF),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.filter_list, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // أزرار التبويب
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: List.generate(_tabs.length, (index) {
                    return Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedTabIndex = index;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _selectedTabIndex == index
                                ? const Color(0xFF5063BF)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                               // إضافة النقطة الحمراء لتبويب "My Task"
                              if (index == 0)
                                Padding(
                                  padding: const EdgeInsets.only(right: 6.0),
                                  child: CircleAvatar(
                                    radius: 3,
                                    backgroundColor: _selectedTabIndex == index ? Colors.white : Colors.red,
                                  ),
                                ),
                              Text(
                                _tabs[index],
                                style: GoogleFonts.nunitoSans(
                                  color: _selectedTabIndex == index
                                      ? Colors.white
                                      : Colors.grey[600],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 20),

              // قائمة المشاريع الأفقية
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    ProjectCard(
                      icon: Icons.developer_mode,
                      title: 'Front End Development',
                      subtitle: 'September 2020',
                      color: Color(0xFF5063BF),
                    ),
                    SizedBox(width: 20),
                    ProjectCard(
                      icon: Icons.design_services,
                      title: 'Graphic Design',
                      subtitle: 'October 2020',
                      color: Color(0xFF50A6BF),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // قسم الـ Process
              Text(
                'Process',
                style: GoogleFonts.nunitoSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const ProcessListItem(
                icon: Icons.assignment,
                title: 'Project Name',
                subtitle: '2 days ago',
                color: Color(0xFFFADBD8),
                iconColor: Color(0xFFE74C3C),
              ),
               const SizedBox(height: 15),
               const ProcessListItem(
                icon: Icons.folder_open,
                title: 'Project Files',
                subtitle: '3 days ago',
                color: Color(0xFFD6EAF8),
                iconColor: Color(0xFF3498DB),
              ),
               const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      // تم حذف شريط التنقل السفلي والزر العائم
    );
  }
}

// ويدجت مخصص لبطاقة المشروع
class ProjectCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const ProjectCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.nunitoSans(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: GoogleFonts.nunitoSans(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ويدجت مخصص لعناصر قائمة الـ Process
class ProcessListItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color iconColor;

  const ProcessListItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.nunitoSans(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.nunitoSans(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: Colors.grey),
        ],
      ),
    );
  }
}
