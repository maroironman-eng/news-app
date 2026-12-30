class Article {
  final String title;
  final String description;
  final String content;
  final String? imageUrl;
  final String sourceName;
  final String publishedAt;

  const Article({
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.sourceName,
    required this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['urlToImage'],
      sourceName: json['source']?['name'] ?? '',
      publishedAt: (json['publishedAt'] ?? '').toString().split('T').first,
    );
  }
}