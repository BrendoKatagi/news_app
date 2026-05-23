import 'package:news_app/data/datasources/news_remote_datasource.dart';
import 'package:news_app/data/result.dart';
import 'package:news_app/domain/entities/article/article.dart';
import 'package:news_app/domain/repositories/news_repository.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDatasource remoteDatasource;

  NewsRepositoryImpl({required this.remoteDatasource});

  @override
  Future<Result<List<Article>>> getNews({int pageSize = 10, int page = 1}) async {
    return await remoteDatasource.getNews(page: page, pageSize: pageSize);
  }
}
