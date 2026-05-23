import 'package:bloc/bloc.dart';
import 'package:news_app/data/repositories/news_repository.dart';
import 'package:news_app/ui/cubit/cubit/news_cubit_state.dart';

class NewsCubitCubit extends Cubit<NewsCubitState> {
  final NewsRepository newsRepository;

  NewsCubitCubit(this.newsRepository) : super(NewsCubitInitial());
}
