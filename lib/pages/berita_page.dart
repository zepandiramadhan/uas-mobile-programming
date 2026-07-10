import 'package:flutter/material.dart';

import '../models/news_model.dart';
import '../services/api_service.dart';
import 'detail_page.dart';

class BeritaPage extends StatefulWidget {
  final int? limit;

  const BeritaPage({super.key, this.limit});

  @override
  State<BeritaPage> createState() => _BeritaPageState();
}

class _BeritaPageState extends State<BeritaPage> {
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

        List<NewsModel> berita = snapshot.data!;

        if (widget.limit != null) {
          berita = berita.take(widget.limit!).toList();
        }

        return ListView.builder(
          itemCount: berita.length,
          itemBuilder: (context, index) {
            final item = berita[index];

            return Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(
                    "${item.id}",
                  ),
                ),
                title: Text(
                  item.headline,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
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