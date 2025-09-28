import 'package:flutter/material.dart';
import 'package:flutter_application_29/models/Article.dart';

class Articles extends StatefulWidget {
  const Articles({super.key});

  @override
  State<Articles> createState() => _ArticlesState();
}

List<Article> articles = [
  Article(
      desq:
          "Unlock your storytelling potential. This workshop covers plot Unlock your storytelling potential. This workshop covers plot",
      title: "Soft skills for exams",
      instructor: "Ahmad jamal",
      id: "sd",
      tags: ["exam", "QA", "Last Part"]),
  Article(
      desq: "Unlock your storytelling potential. This workshop covers plot",
      title: "Soft skills for exams",
      instructor: "Ahmad jamal",
      id: "sd",
      tags: ["exam", "QA", "Last Part"]),
  Article(
      desq: "Unlock your storytelling potential. This workshop covers plot",
      title: "Soft skills for exams",
      instructor: "Ahmad jamal",
      id: "sd",
      tags: ["exam", "QA", "Last Part", "sd"]),
  Article(
      desq: "Unlock your storytelling potential. This workshop covers plot",
      title: "Soft skills for exams",
      instructor: "Ahmad jamal",
      id: "sd",
      tags: ["exam", "QA", "Last Part"]),
];

List<Color> cl = [
  Color(0xffC7EF59),
  Color(0xff39520F),
  Color(0xffFFD729),
  Color(0xff6577FE),
  Color(0xffE5652E),
  Color(0xff8943FF),
  Color(0xff11283E),
];

List<String> specs = ["All", "Science", "Math", "Phisics"];
String selectedSpec = "All";

class _ArticlesState extends State<Articles> {
  Color primary = Color.fromARGB(255, 220, 236, 245);
  Color secoundry = Color(0xFF005C5C);
  Color thirty = Color(0xFFFFD700);
  Color primaryFixed = Color.fromARGB(255, 247, 252, 255);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: primary,
        body: SafeArea(
            child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.trending_up_rounded,
                      size: 40, color: const Color.fromARGB(255, 38, 85, 167)),
                  Text(
                    "Atricles",
                    style: TextStyle(fontSize: 40, color: Colors.blueAccent),
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                height: 40,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: specs.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSpec = specs[index];
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 10),
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            color: selectedSpec == specs[index]
                                ? Colors.blueAccent
                                : Colors.white54,
                            borderRadius:
                                BorderRadius.all(Radius.circular(100))),
                        child: Text(
                          "${specs[index]}",
                          style: TextStyle(
                              color: selectedSpec == specs[index]
                                  ? Colors.white
                                  : Colors.black),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                height: articles.length * 270,
                child: ListView.builder(
                  itemCount: articles.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      child: Container(
                        margin: EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                            color: cl[index].withAlpha(130),
                            borderRadius: BorderRadius.all(Radius.circular(15))),
                        width: double.infinity,
                        height: 250,
                        padding:
                            EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              articles[index].title,
                              style: TextStyle(
                                  fontSize: 30, fontWeight: FontWeight.w500),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Container(
                              // color: Colors.blue,
                              height: 40,
                              child: Wrap(
                                  children: List.generate(
                                      articles[index].tags.length, (i) {
                                return Container(
                                  margin: EdgeInsets.only(right: 5, bottom: 5),
                                  child: Text(
                                    "${articles[index].tags[i]},",
                                    style: TextStyle(fontSize: 15),
                                  ),
                                );
                              })),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            Text(articles[index].desq,
                                style: TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.w400))
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}
