import 'package:news_app/data/result.dart';
import 'package:news_app/domain/entities/article/article.dart';

abstract class NewsRepository {
  Future<Result<List<Article>>> getNews({int pageSize = 10, int page = 1});
}
