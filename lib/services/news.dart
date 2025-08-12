

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/models/article_model.dart';

class News{

  List<ArticleModel> news = [];

  Future<void> getNews()async{
    String url = "https://newsapi.org/v2/everything?domains=techcrunch.com,thenextweb.com&apiKey=36d80bdbf0c64ceca6e8e8c2fd2087d9";

    final response = await http.get(Uri.parse(url));

    final jsonData = jsonDecode(response.body);

    if(jsonData['status']=='ok'){
      jsonData['articles'].forEach((element){
        if(element['urlToImage']!=null && element['description']!=null){
           ArticleModel articleModel = ArticleModel(
             author: element['author'],
             title: element['title'],
             description: element['description'],
             url: element['url'],
             urlToImage: element['urlToImage'],
             content: element['content'],
           );
           news.add(articleModel);
        }
      });
    }
  }
}