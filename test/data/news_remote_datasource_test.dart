import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:news_app/data/datasources/news_remote_datasource.dart';
import 'package:news_app/data/result.dart';
import 'package:news_app/domain/entities/article/article.dart';
import 'package:news_app/helpers/network_helper.dart';

import 'mock_news_result.dart';
import 'news_remote_datasource_test.mocks.dart';

@GenerateMocks([NetworkHelper])
void main() {
  late NewsRemoteDatasource newsRemoteDatasource;
  late MockNetworkHelper mockNetworkHelper;

  setUp(() {
    mockNetworkHelper = MockNetworkHelper();
    newsRemoteDatasource = NewsRemoteDatasourceImpl(client: mockNetworkHelper);

    when(mockNetworkHelper.get('v2/everything', null, params: anyNamed('params')))
        .thenAnswer((_) async => Response(json.encode(MockNewsResult.successResponse), 200));
  });

  test('should call get endpoint with default values when no parameters are given', () async {
    await newsRemoteDatasource.getNews();

    verify(mockNetworkHelper.get('v2/everything', null, params: <String, String>{'pageSize': '10', 'page': '1'})).called(1);
  });

  test('should call get endpoint with specifig parameters', () async {
    await newsRemoteDatasource.getNews(pageSize: 12, page: 2);

    verify(mockNetworkHelper.get('v2/everything', null, params: <String, String>{'pageSize': '12', 'page': '2'})).called(1);
  });

  test('should return successfull result, when API returns success', () async {
    final Result<List<Article>> result = await newsRemoteDatasource.getNews();

    expect(result is Success<List<Article>>, isTrue);
    expect((result as Success).value is List<Article>, isTrue);
    expect(((result as Success).value as List<Article>).first.url, MockNewsResult.successResponse['articles'][0]['url']);
    verify(mockNetworkHelper.get('v2/everything', null, params: <String, String>{'pageSize': '10', 'page': '1'})).called(1);
  });
}
