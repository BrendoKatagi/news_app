import 'package:equatable/equatable.dart';

class NewsList extends Equatable {
  final String status;
  final int totalResults;

  const NewsList({required this.status, required this.totalResults});

  factory NewsList.fromJson(Map<String, dynamic> json) {
    return NewsList(
      status: json['status'],
      totalResults: json['totalResults'],
    );
  }

  @override
  List<Object?> get props => [status, totalResults];
}
