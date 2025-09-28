import 'package:flutter/material.dart';
import 'package:flutter_application_29/models/review.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';

class CourseDetailsPage extends StatefulWidget {
  int? index;
  String? id;
  String? title;
  String? instructor;
  double? duration;
  int? lessons;
  double? price;
  String? spec;
  String? desq;
  List<Review>? reviews;

  CourseDetailsPage({
    super.key,
    this.index,
    this.spec,
    this.title,
    this.instructor,
    this.duration,
    this.lessons,
    this.price,
    this.reviews,
    this.id,
    this.desq,
  });

  @override
  State<CourseDetailsPage> createState() => _CourseDetailsPageState();
}

class _CourseDetailsPageState extends State<CourseDetailsPage> {
  List data = [];
  bool isLouding = false;




  Color primary = Color(0xffF5F5DC);
  Color secoundry = Color(0xFF005C5C);
  Color thirty = Color(0xFFFFD700);
  Color primaryFixed =  Color.fromARGB(255, 254, 254, 249);

  bool _cuurentSectionIsDetails = true;

  void changeSectionToDatails() {
    if (_cuurentSectionIsDetails) {
      setState(() {
        _cuurentSectionIsDetails = false;
      });
    }
  }

  void changeSectionToReviews() {
    if (!_cuurentSectionIsDetails) {
      setState(() {
        _cuurentSectionIsDetails = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppThemes().lightheme,
      home: Scaffold(
          backgroundColor: primaryFixed,
          body: Container(
              key: UniqueKey(),
              child: isLouding == true
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : SafeArea(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Hero(
                                    tag: widget.index!,
                                    child: Container(
                                      height: 200,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(20)),
                                        image: DecorationImage(
                                            fit: BoxFit.cover,
                                            image: AssetImage("images/1.png")),
                                        color: Colors.grey[500],
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.play_circle_outline,
                                          size: 80,
                                          color: Colors.grey[100],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.only(top: 20),
                                    decoration: BoxDecoration(
                                        // color: Colors.amber,
                                        // borderRadius: BorderRadius.vertical(top: Radius.circular(30))
                                        ),
                                    child: Container(
                                      // padding: const EdgeInsets.all(20),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            widget.title!,
                                            style: const TextStyle(
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Icon(Icons.access_time,
                                                      size: 20,
                                                      color: Colors.grey[600]),
                                                  const SizedBox(width: 5),
                                                  Text(
                                                    widget.duration! >= 60
                                                        ? "${(widget.duration! / 60).toStringAsFixed(1)}h"
                                                        : "${widget.duration}m",
                                                    style: TextStyle(
                                                      color: Colors.grey[600],
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Icon(Icons.book,
                                                      size: 20,
                                                      color: Colors.grey[600]),
                                                  const SizedBox(width: 5),
                                                  Text(
                                                    '${widget.lessons} lessons',
                                                    style: TextStyle(
                                                      color: Colors.grey[600],
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Text(
                                                '${widget.price}',
                                                style: TextStyle(
                                                  fontSize: 28,
                                                  fontWeight: FontWeight.bold,
                                                  color: const Color.fromARGB(
                                                      255, 0, 0, 0),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 20),
                                          Container(
                                            height: 50,
                                            child: Row(
                                              children: [
                                                Container(
                                                    clipBehavior:
                                                        Clip.antiAlias,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  10)),
                                                    ),
                                                    width: 50,
                                                    height: 50,
                                                    child: Image.asset(
                                                        "images/e.jpg")),
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                Container(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text(
                                                        style: TextStyle(
                                                            fontSize: 16),
                                                        '${widget.instructor}',
                                                      ),
                                                      Text(
                                                        "English teacher",
                                                        style: TextStyle(
                                                          color:
                                                              Colors.grey[600],
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 30),
                                          const SizedBox(height: 30),
                                          Container(
                                            decoration: BoxDecoration(
                                                color: Colors.grey[200],
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(25))),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 4),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                    child: TextButton(
                                                        style: ButtonStyle(
                                                            backgroundColor: _cuurentSectionIsDetails
                                                                ? WidgetStatePropertyAll(
                                                                    Colors
                                                                        .white)
                                                                : WidgetStatePropertyAll(
                                                                    Colors.grey[
                                                                        200])),
                                                        onPressed: () {
                                                          changeSectionToReviews();
                                                        },
                                                        child:
                                                            Text("Details"))),
                                                Expanded(
                                                    child: TextButton(
                                                        style: ButtonStyle(
                                                            backgroundColor: _cuurentSectionIsDetails
                                                                ? WidgetStatePropertyAll(
                                                                    Colors.grey[
                                                                        200])
                                                                : WidgetStatePropertyAll(
                                                                    Colors
                                                                        .white)),
                                                        onPressed: () {
                                                          changeSectionToDatails();
                                                        },
                                                        child: Text("Reviews")))
                                              ],
                                            ),
                                          ),
                                          Container(
                                            height: 200,
                                            padding: EdgeInsets.all(8),
                                            child: _cuurentSectionIsDetails
                                                ? Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      const Text(
                                                        'About this course',
                                                        style: TextStyle(
                                                          fontSize: 20,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                      const SizedBox(
                                                          height: 10),
                                                      Text(
                                                        widget.desq!,
                                                        style: TextStyle(
                                                          color:
                                                              Colors.grey[600],
                                                          height: 1.5,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        height: 10,
                                                      ),
                                                      Row(
                                                        children: [
                                                          Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                "Students",
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        16,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500),
                                                              ),
                                                              Text(
                                                                "12,123",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .grey),
                                                              )
                                                            ],
                                                          ),
                                                          SizedBox(
                                                            width: 100,
                                                          ),
                                                          Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text("Subtitle",
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500)),
                                                              Text(
                                                                "english",
                                                                style: TextStyle(
                                                                    color: Colors
                                                                        .grey),
                                                              )
                                                            ],
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  )
                                                : Column(
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          const Text(
                                                            'Reviews',
                                                            style: TextStyle(
                                                              fontSize: 20,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                          TextButton(
                                                            onPressed: () {
                                                              // Navigator.push(
                                                              //   context,
                                                              //   MaterialPageRoute(
                                                              //     builder: (context) => CourseReviewsPage(
                                                              //       reviews:widget.reviews<Review>,
                                                              //     ),
                                                              //   ),
                                                              // );
                                                            },
                                                            style: TextButton
                                                                .styleFrom(
                                                              foregroundColor:
                                                                  Colors
                                                                      .deepPurple,
                                                            ),
                                                            child: Text(
                                                              '${widget.reviews!.length} Reviews',
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      // if (widget.reviews!
                                                      //     .isNotEmpty) ...[
                                                      //   Container(
                                                      //     margin:
                                                      //         const EdgeInsets
                                                      //             .only(
                                                      //             top: 10),
                                                      //     padding:
                                                      //         const EdgeInsets
                                                      //             .all(15),
                                                      //     decoration:
                                                      //         BoxDecoration(
                                                      //       color: Colors.white,
                                                      //       borderRadius:
                                                      //           BorderRadius
                                                      //               .circular(
                                                      //                   10),
                                                      //       boxShadow: [
                                                      //         BoxShadow(
                                                      //           color: Colors
                                                      //               .grey
                                                      //               .withOpacity(
                                                      //                   0.1),
                                                      //           spreadRadius: 1,
                                                      //           blurRadius: 5,
                                                      //           offset:
                                                      //               const Offset(
                                                      //                   0, 3),
                                                      //         ),
                                                      //       ],
                                                      //     ),
                                                      //     child: Column(
                                                      //       crossAxisAlignment:
                                                      //           CrossAxisAlignment
                                                      //               .start,
                                                      //       children: [
                                                      //         Row(
                                                      //           children: [
                                                      //             CircleAvatar(
                                                      //               radius: 20,
                                                      //               backgroundColor:
                                                      //                   Colors.grey[
                                                      //                       200],
                                                      //               child: widget
                                                      //                       .reviews!
                                                      //                       .first
                                                      //                       .userImage
                                                      //                       .isEmpty
                                                      //                   ? const Icon(
                                                      //                       Icons.person,
                                                      //                       color:
                                                      //                           Colors.grey,
                                                      //                     )
                                                      //                   : null,
                                                      //             ),
                                                      //             const SizedBox(
                                                      //                 width:
                                                      //                     10),
                                                      //             Column(
                                                      //               crossAxisAlignment:
                                                      //                   CrossAxisAlignment
                                                      //                       .start,
                                                      //               children: [
                                                      //                 Text(
                                                      //                   widget
                                                      //                       .reviews!
                                                      //                       .first
                                                      //                       .userName,
                                                      //                   style:
                                                      //                       const TextStyle(
                                                      //                     fontWeight:
                                                      //                         FontWeight.bold,
                                                      //                   ),
                                                      //                 ),
                                                      //                 Text(
                                                      //                   '${widget.reviews!.first.date.day}/${widget.reviews!.first.date.month}/${widget.reviews!.first.date.year}',
                                                      //                   style:
                                                      //                       TextStyle(
                                                      //                     color:
                                                      //                         Colors.grey[600],
                                                      //                     fontSize:
                                                      //                         12,
                                                      //                   ),
                                                      //                 ),
                                                      //               ],
                                                      //             ),
                                                      //             const Spacer(),
                                                      //             Row(
                                                      //               children: [
                                                      //                 const Icon(
                                                      //                   Icons
                                                      //                       .star,
                                                      //                   color: Colors
                                                      //                       .amber,
                                                      //                   size:
                                                      //                       18,
                                                      //                 ),
                                                      //                 const SizedBox(
                                                      //                     width:
                                                      //                         4),
                                                      //                 Text(
                                                      //                   widget
                                                      //                       .reviews!
                                                      //                       .first
                                                      //                       .rating
                                                      //                       .toString(),
                                                      //                   style:
                                                      //                       const TextStyle(
                                                      //                     fontWeight:
                                                      //                         FontWeight.bold,
                                                      //                   ),
                                                      //                 ),
                                                      //               ],
                                                      //             ),
                                                      //           ],
                                                      //         ),
                                                      //         const SizedBox(
                                                      //             height: 10),
                                                      //         Text(
                                                      //           widget
                                                      //               .reviews!
                                                      //               .first
                                                      //               .comment,
                                                      //           style:
                                                      //               TextStyle(
                                                      //             color: Colors
                                                      //                     .grey[
                                                      //                 700],
                                                      //           ),
                                                      //         ),
                                                      //       ],
                                                      //     ),
                                                      //   ),
                                                      // ],
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                   Radius
                                                                      .circular(
                                                                          20)),
                                                          color:secoundry.withAlpha(100),
                                                        ),
                                                        height: 100,
                                                        child: data.isEmpty
                                                            ? Center(
                                                                child: Text(
                                                                    "No Data"))
                                                            : ListView.builder(
                                                                itemCount:
                                                                    data.length,
                                                                itemBuilder:
                                                                    (BuildContext
                                                                            context,
                                                                        int index) {
                                                                  return Card(
                                                                    child:
                                                                        ListTile(
                                                                      title: Text(
                                                                          "${data[index]['name']}"),
                                                                    ),
                                                                  );
                                                                },
                                                              ),
                                                      )
                                                    ],
                                                  ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.all(16),
                              child: MaterialButton(onPressed:() {
                                
                              }, 
                              color: secoundry,
                              height: 60,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(Radius.circular(5))
                              ),
                              child: Text("Enroll" , style: TextStyle(color: primary , fontSize: 30),),),
                            )
                          ],
                        ),
                      ),
                    ))),
    );
  }
}
