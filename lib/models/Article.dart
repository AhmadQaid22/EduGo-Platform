class Article {
  String desq;
  String title;
  String instructor;
  List <String> tags ;
  bool isBookmarked;
  String id;

  Article({
    required this.desq,
    required this.title,
    required this.instructor,
    this.isBookmarked = false,
    required this.id,
     required this.tags,
  });
  // دالة لتحويل كائن Course إلى Map لتخزينه في get_storage
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'desq' : desq,
      'instructor' : instructor,
      'isBookmarked' : isBookmarked,
      'id' : id,
      'tags' : tags, 
    };
  }

  // دالة لإنشاء كائن Course من Map تم استرداده من get_storage
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      desq: json['desq'] ?? '',
      title: json['title'] ?? '',
      instructor: json['instructor'] ?? '',
      id: json['id'] ?? '',
      isBookmarked: json['isBookmarked'] ?? false,
      tags: json['tags'] ?? [],
    );
  }
}
