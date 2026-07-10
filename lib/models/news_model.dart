class NewsModel {
  final int id;
  final String headline;
  final String abstract;
  final String body;
  final String author;
  final String date;
  final String articleUri;

  NewsModel({
    required this.id,
    required this.headline,
    required this.abstract,
    required this.body,
    required this.author,
    required this.date,
    required this.articleUri,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json["id"] ?? 0,
      headline: json["headline"] ?? "",
      abstract: json["abstract"] ?? "",
      body: json["body"] ?? "",
      author: json["author"] ?? "",
      date: json["date"] ?? "",
      articleUri: json["article_uri"] ?? "",
    );
  }
}