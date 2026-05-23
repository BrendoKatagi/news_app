import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/data/models/news.dart';

void main() {
  test('isSuccessfull should return true when status is ok', () {
    final NewsModel news = NewsModel(status: 'ok');

    expect(news.isSuccessfull, isTrue);
  });

  test('isSuccessfull should return false when status is different of ok', () {
    final NewsModel news = NewsModel(status: 'error');

    expect(news.isSuccessfull, isFalse);
  });
}
