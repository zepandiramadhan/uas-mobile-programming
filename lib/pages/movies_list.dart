import 'package:flutter/material.dart';

import '../models/news_model.dart';
import '../services/api_service.dart';
import 'detail_page.dart';

class MoviesList extends StatefulWidget {
  const MoviesList({super.key});

  @override
  State<MoviesList> createState() => _MoviesListState();
}

class _MoviesListState extends State<MoviesList> {
  late Future<List<NewsModel>> futureNews;

  @override
  void initState() {
    super.initState();
    futureNews = ApiService().getNews();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<NewsModel>>(
      future: futureNews,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(snapshot.error.toString()),
          );
        }

        final news = snapshot.data!;

        return ListView.builder(
          itemCount: news.length,
          itemBuilder: (context, index) {
            final item = news[index];

            return Card(
              margin: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text("${item.id}"),
                ),
                title: Text(item.headline),
                subtitle: Text(
                  item.abstract,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(news: item),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}