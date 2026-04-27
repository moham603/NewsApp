import 'dart:io';

import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:news_app/data/model/news_model.dart';

import 'package:news_app/core/network/result_api.dart';

abstract class HomeApi {
  static Future<ResultApi<NewsModel>> getNews() async {
    // https://newsapi.org/v2/everything?q=bitcoin&apiKey=bcaff0bbffdc47c3bdad749dacd5a5bf
    try {
      Uri url = Uri.https("newsapi.org", "/v2/everything", {
        "q": "bitcoin",
        "apiKey": "bcaff0bbffdc47c3bdad749dacd5a5bf",
      });
      var response = await http.get(url);
      String responseBody = response.body;
      if (response.statusCode >= 200 && response.statusCode < 300) {
        Map<String, dynamic> json = jsonDecode(responseBody);
        final model = NewsModel.fromJson(json);
        return SuccessApi<NewsModel>(model);
      } else if (response.statusCode == 401) {
        return ErrorApi<NewsModel>(
          "Unauthorized: Invalid API Key or permissions.",
        );
      } else if (response.statusCode == 404) {
        return ErrorApi<NewsModel>("Resource not found.");
      } else if (response.statusCode >= 400 && response.statusCode < 500) {
        return ErrorApi<NewsModel>(
          "Client error: ${response.statusCode}. Please check your request.",
        );
      } else {
        return ErrorApi<NewsModel>(
          "Server error: ${response.statusCode}. Please try again later.",
        );
      }
    } on SocketException {
      return ErrorApi<NewsModel>("not internet connection");
    } catch (e) {
      return ErrorApi<NewsModel>("Error Api try again later");
    }
  }
}
