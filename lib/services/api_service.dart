import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/news_model.dart';

class ApiService {
  static const String apiUrl =
      "https://fakenews.squirro.com/news/sport";

  Future<List<NewsModel>> getNews() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      List news = jsonData["news"];

      return news
          .map((item) => NewsModel.fromJson(item))
          .toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }
}