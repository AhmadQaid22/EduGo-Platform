import 'package:flutter/material.dart';

class Slideable extends StatefulWidget {
  const Slideable({super.key});

  @override
  State<Slideable> createState() => _SlideableState();
}

class _SlideableState extends State<Slideable> {
  bool iscollpaseed = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          iscollpaseed = !iscollpaseed;
        });
      },
      child: Container(
          // height: 300,
          padding: const EdgeInsets.all(0),
          decoration: const BoxDecoration(
              // color: Colors.grey[200],
              borderRadius: BorderRadius.all(Radius.circular(15))),
          child: Card(
            color: Colors.white,
            child: Column(
              children: [
                Container(
                  // color: Colors.amber,
                  height: 100,
                  alignment: Alignment.center,
                  child: ListTile(
                    onTap: () {
                      setState(() {
                        iscollpaseed = !iscollpaseed;
                      });
                    },
                    title: const Text("Are we social media Platform"),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.arrow_forward_ios_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          iscollpaseed = !iscollpaseed;
                        });
                      },
                    ),
                  ),
                ),
                Container(
                  child: iscollpaseed ? const Divider() : Container(),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: iscollpaseed ? 200 : 0,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: const Text(
                      "Enter your TIN in the appropriate box. The TIN provided must match the name given on line 1 to avoid backup withholding. For individuals, this is generally your social security number (SSN). However, for aresident alien, sole proprietor, or disregarded entity, see the instructions for Part I, later. For other entities, it is your employer identification number (EIN). If you do not have a number, see How to get a TIN, later."),
                )
              ],
            ),
          )),
    );
  }
}
