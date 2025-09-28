import 'package:flutter/material.dart';
import 'package:flutter_application_29/models/review.dart';
import 'package:flutter_application_29/pages/darkModePage.dart';
import 'package:flutter_application_29/themes/AppThemes.dart';
import 'package:flutter_application_29/themes/themeController.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class CourseReviewsPage extends StatefulWidget {
  final List<Review> reviews;

  const CourseReviewsPage({
    super.key,
    required this.reviews,
  });

  @override
  State<CourseReviewsPage> createState() => _CourseReviewsPageState();
}

class _CourseReviewsPageState extends State<CourseReviewsPage> {
  final _commentController = TextEditingController();
  double _rating = 5.0;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _addReview() {
    if (_commentController.text.isEmpty) return;

    final newReview = Review(
      userName: 'Current User', // Replace with actual user name
      userImage: '', // Replace with actual user image
      rating: _rating,
      comment: _commentController.text,
      date: DateTime.now(),
    );

    setState(() {
      widget.reviews.add(newReview);
    });

    _commentController.clear();
    _rating = 5.0;
  }

  @override
  Widget build(BuildContext context) {
    ThemeController themeController = Get.find();
    final theme =
        themeController.isDark ? AppThemes().darkTheme.colorScheme : AppThemes().lightheme.colorScheme;
    bool isDark = themeController.isDark;
    return Scaffold(
      backgroundColor:isDark ? theme.surface : Colors.grey[100],
      appBar: AppBar(
        backgroundColor: isDark ?  theme.primary : Colors.white,
        elevation: 0,
        leading: IconButton(
          color: isDark ? Colors.white : Colors.black,
          icon:  Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title:  Text(
          'Course Reviews',
          style: TextStyle(color: isDark ? Colors.white : Colors.black),
        ),
      ),
      body: Column(
        children: [
          // Add review section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color:isDark ?  theme.primary : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Add Your Review',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                // RatingBar.builder(
                //   initialRating: _rating,
                //   minRating: 1,
                //   direction: Axis.horizontal,
                //   allowHalfRating: true,
                //   itemCount: 5,
                //   itemSize: 30,
                //   itemBuilder: (context, _) => const Icon(
                //     Icons.star,
                //     color: Colors.amber,
                //   ),
                //   onRatingUpdate: (rating) {
                //     setState(() {
                //       _rating = rating;
                //     });
                //   },
                // ),
                const SizedBox(height: 15),
                TextField(
                  controller: _commentController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Write your review...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _addReview,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Submit Review',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Reviews list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: widget.reviews.length,
              itemBuilder: (context, index) {
                final review = widget.reviews[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color:isDark ?  theme.secondary : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(50))),
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.grey[200],
                              child: review.userImage.isEmpty
                                  ? const Icon(
                                      Icons.person,
                                      color: Colors.grey,
                                    )
                                  : Image.asset(
                                      widget.reviews[index].userImage),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                review.userName,
                                style:  TextStyle(
                                  color: isDark ? Colors.white : Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${review.date.day}/${review.date.month}/${review.date.year}',
                                style: TextStyle(
                                  color: isDark ? Colors.white : Colors.grey[600],
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                review.rating.toString(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        review.comment,
                        style: TextStyle(
                          color:isDark ? Colors.white : Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
