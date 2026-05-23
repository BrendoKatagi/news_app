import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/domain/entities/article/article.dart';
import 'package:news_app/helpers/get_it.dart';
import 'package:news_app/ui/cubit/cubit/news_cubit_cubit.dart';
import 'package:news_app/ui/cubit/cubit/news_cubit_state.dart';

void main() {
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      theme: ThemeData(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News App'),
      ),
      body: BlocProvider(
        create: (context) => DI().getIt.get<NewsCubitCubit>(),
        child: BlocBuilder<NewsCubitCubit, NewsCubitState>(
          builder: (context, state) {
            if (state is NewsLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is NewsError) {
              //show error screen
            }

            if (state is NewsSuccess) {
              final List<Article> articles = state.articles;

              return Column(
                children: [
                  ListView.builder(
                    itemCount: articles.length,
                    itemBuilder: (context, index) {
                      final Article article = articles[index];
                      //show card with content
                    },
                  ),
                ],
              );
            }

            //show empty screen
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
