import 'dart:convert';

import 'package:http/http.dart';
import 'package:news_app/data/models/news.dart';
import 'package:news_app/data/result.dart';
import 'package:news_app/domain/entities/article/article.dart';
import 'package:news_app/helpers/network_helper.dart';

abstract class NewsRemoteDatasource {
  Future<Result<List<Article>>> getNews({int pageSize = 10, int page = 1});
}

class NewsRemoteDatasourceImpl implements NewsRemoteDatasource {
  final NetworkHelper client;

  NewsRemoteDatasourceImpl({required this.client});

  static const String _newsEverythingEndpoint = 'v2/everything';

  @override
  Future<Result<List<Article>>> getNews({int pageSize = 10, int page = 1}) async {
    try {
      final Map<String, String> params = {
        'pageSize': pageSize.toString(),
        'page': page.toString(),
      };

      final Response result = await client.get(_newsEverythingEndpoint, null, params: params);

      final Map<String, dynamic> resultJson = json.decode(result.body);
      final NewsModel news = NewsModel.fromJson(resultJson);

      //API always return status 200, so we should validate the response
      if (!news.isSuccessfull) Result.error(Exception(resultJson['message']));

      return Result.success(NewsModel.fromJson(json.decode(result.body)).articles ?? []);
    } catch (e) {
      return Result.error(Exception('Something wrong happened'));
    }
  }
}
