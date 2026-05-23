import '../../../domain/entities/article/article.dart';

class NewsCubitState {}

class NewsCubitInitial extends NewsCubitState {}

class NewsLoading extends NewsCubitState {}

class NewsSuccess extends NewsCubitState {
  final List<Article> articles;

  NewsSuccess({required this.articles});
}

class NewsError extends NewsCubitState {
  final String message;

  NewsError({required this.message});
}
