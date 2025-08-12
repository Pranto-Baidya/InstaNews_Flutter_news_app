

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/models/search_news_model.dart';

class ApiService{

  static Future<List<Articles>> searchNews(String query)async{

    String url = "https://newsapi.org/v2/everything?q=$query&apiKey=36d80bdbf0c64ceca6e8e8c2fd2087d9";

    final response = await http.get(Uri.parse(url));

      if(response.statusCode==200){
        Map<String, dynamic> jsonData = jsonDecode(response.body);
        List<dynamic> data = jsonData['articles'];
        return data.map((i)=>Articles.fromJson(i)).toList();
      }
      else{
        print("Error : ${response.body}");
        throw "Something went wrong";
      }
  }

}