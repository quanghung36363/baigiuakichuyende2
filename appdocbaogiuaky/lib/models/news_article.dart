class NewsArticle {
  final int id;
  final String title;
  final String body;
  final String imageUrl;
  final DateTime publishDate;

  NewsArticle({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.publishDate,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'No Title',
      body: json['body'] ?? 'No Content',
      // Sử dụng API picsum.photos để có ảnh minh họa ngẫu nhiên
      imageUrl: 'https://picsum.photos/seed/${json['id']}/400/200',
      publishDate: DateTime.now().subtract(
        Duration(hours: (json['id'] ?? 1) * 5),
      ),
    );
  }

  // Phương thức để chuyển đổi khi lưu vào danh sách yêu thích
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'imageUrl': imageUrl,
      'publishDate': publishDate.toIso8601String(),
    };
  }

  factory NewsArticle.fromFavoriteJson(Map<String, dynamic> json) {
    return NewsArticle(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      imageUrl: json['imageUrl'],
      publishDate: DateTime.parse(json['publishDate']),
    );
  }
}