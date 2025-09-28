import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';

class OnBourding extends StatefulWidget {
  final List<String> imagePaths;
  const OnBourding({super.key, required this.imagePaths});

  @override
  State<OnBourding> createState() => _OnbourdingState();
}

int _currentPage = 0;
final PageController _pageController = PageController();
List images = ["images/Bourd1.png", "images/Bourd2.png", "images/Bourd3.png"];

class _OnbourdingState extends State<OnBourding> {
  get imagePaths => widget.imagePaths;

  double left = 0;
  double width = 10;

  Future<void> _doAnimatationToRight() async {
    setState(() {
      width = 25;
    });
    await Future.delayed(Duration(milliseconds: 300));

    setState(() {
      left = 15;
    });
    await Future.delayed(Duration(milliseconds: 300));
    setState(() {
      width = 10;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            body: Stack(children: [
      PageView.builder(
        controller: _pageController,
        itemCount: 3,
        itemBuilder: (BuildContext context, int index) {
          return Image.asset(
            widget.imagePaths[index],
            fit: BoxFit.cover,
          );
        },
        onPageChanged: (pageIndex) {
          setState(() {
            _currentPage = pageIndex;
            print(_currentPage);
            print(pageIndex);
          });
        },
      ),
      Positioned(
          bottom: 20,
          right: 20,
          child: _currentPage == 2
              ? SizedBox(
                  height: 60,
                  child: MaterialButton(
                    color: Colors.amber,
                    onPressed: () {
                      Get.offAndToNamed("/login");
                    },
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadiusGeometry.all(Radius.circular(15)),
                    ),
                    child: Text(
                      "Start Learning",
                      style: TextStyle(
                          fontFamily: "Tajawal",
                          fontSize: 15,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                )
              : SizedBox(
                  height: 60,
                  child: MaterialButton(
                    minWidth: 40,
                    color: Colors.grey[200],
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadiusGeometry.all(Radius.circular(15)),
                    ),
                    onPressed: () {
                      setState(() {
                        // _doAnimatationToRight();
                        _pageController.nextPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.ease);
                      });
                    },
                    child: Icon(
                      MingCute.right_line,
                      size: 30,
                    ),
                  ),
                )),
      Positioned(
          bottom: 20,
          left: 20,
          child: SizedBox(
            height: 60,
            child: _currentPage == 0
                ? Container()
                : MaterialButton(
                    minWidth: 40,
                    color: Colors.grey[200],
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadiusGeometry.all(Radius.circular(15)),
                    ),
                    onPressed: () {
                      setState(() {
                        _pageController.previousPage(
                            duration: Duration(milliseconds: 500),
                            curve: Curves.ease);
                      });
                    },
                    child: Icon(
                      MingCute.left_line,
                      size: 30,
                    ),
                  ),
          )),
      Positioned(
          bottom: 45,
          left: Get.width / 2 - 20,
          child: Stack(children: [
            Row(
              spacing: 5,
              children: List.generate(3, (index) {
                return Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(50)),
                      color: _currentPage == index
                          ? Colors.blueAccent
                          : Colors.white),
                );
              }),
            ),
          ])),
    ])));
  }
}
