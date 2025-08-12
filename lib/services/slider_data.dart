

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/models/article_model.dart';
import 'package:news_app/models/slider_model.dart';

class Sliders{

  List<SliderModel> sliders = [];

  Future<void> getSliderNews()async{
    String url = "https://newsapi.org/v2/top-headlines?country=us&apiKey=36d80bdbf0c64ceca6e8e8c2fd2087d9";

    final response = await http.get(Uri.parse(url));

    final jsonData = jsonDecode(response.body);

    if(jsonData['status']=='ok'){
      jsonData['articles'].forEach((element){
        if(element['urlToImage']!=null && element['description']!=null){
          SliderModel sliderModel = SliderModel(
            author: element['author'],
            title: element['title'],
            description: element['description'],
            url: element['url'],
            urlToImage: element['urlToImage'],
            content: element['content'],
          );
          sliders.add(sliderModel);
        }
      });
    }
  }
}