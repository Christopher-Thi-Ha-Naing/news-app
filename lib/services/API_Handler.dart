import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:news_app/models/article_model.dart';

class ApiHandler {
  // Supplied at run/build time, never committed. See "Setup & Run" in README.md.
  static const String _apiKey = String.fromEnvironment('NEWS_API_KEY');

  static Future<http.Response> _get(String url) {
    if (_apiKey.isEmpty) {
      const message =
          'NEWS_API_KEY is missing. Run the app with '
          '--dart-define-from-file=env.json (see README).';
      debugPrint(message);
      throw message;
    }
    return http.get(Uri.parse(url), headers: {'X-Api-Key': _apiKey});
  }

  static Future<List<ArticleModel>> getTopTrending({String? limit}) async {
    List<ArticleModel> articles = [];
    try {
      String url =
          "https://newsapi.org/v2/top-headlines?sources=techcrunch";

      var response = await _get(url);
      var data = jsonDecode(response.body);
      List snap = [];

      if (data["status"] == "ok") {
        data["articles"].forEach((element) {
          if (element["urlToImage"] != null && element["description"] != null) {
            snap.add(element);
            articles = ArticleModel.articlesfromSnapshot(snap);
          }
        });
      }
      return articles;
    } catch (err) {
      throw err.toString();
    }
  }

  static Future<List<ArticleModel>> getCategory(String category) async {
    List<ArticleModel> articles = [];
    try {
      String url =
          "https://newsapi.org/v2/top-headlines?country=us&category=$category";

      var response = await _get(url);
      var data = jsonDecode(response.body);
      List snap = [];

      if (data["status"] == "ok") {
        data["articles"].forEach((element) {
          if (element["urlToImage"] != null && element["description"] != null) {
            snap.add(element);
            articles = ArticleModel.articlesfromSnapshot(snap);
          }
        });
      }
      print(articles);
      return articles;
    } catch (err) {
      throw err.toString();
    }
  }

  static Future<List<ArticleModel>> getData({String? limit}) async {
    List<ArticleModel> articles = [];
    try {
      String url =
          "https://newsapi.org/v2/everything?domains=wsj.com";

      var response = await _get(url);
      var data = jsonDecode(response.body);
      List snap = [];

      if (data["status"] == "ok") {
        data["articles"].forEach((element) {
          if (element["urlToImage"] != null && element["description"] != null) {
            snap.add(element);
            articles = ArticleModel.articlesfromSnapshot(snap);
          }
        });
      }
      return articles;
    } catch (err) {
      throw err.toString();
    }
  }
}
