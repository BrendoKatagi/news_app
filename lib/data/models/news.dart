import 'package:news_app/domain/entities/article/article.dart';

class NewsModel {
  final String status;
  final int? totalResult;
  final List<Article>? articles;

  NewsModel({
    required this.status,
    this.totalResult,
    this.articles,
  });

  bool get isSuccessfull {
    if (status == 'ok') return true;
    return false;
  }

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      status: json['status'],
      totalResult: json['totalResult'],
      articles: (json['articles'] as List).map((article) => Article.fromJson(article)).toList(),
    );
  }
}
