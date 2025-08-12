import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../models/article_model.dart';
import '../models/category_model.dart';
import '../models/slider_model.dart';
import '../services/news.dart';
import '../services/slider_data.dart';
import 'category_news_webView.dart';

class ViewAllNews extends StatefulWidget {
  String allNews;
  ViewAllNews({super.key, required this.allNews});

  @override
  State<ViewAllNews> createState() => _ViewAllNewsState();
}

class _ViewAllNewsState extends State<ViewAllNews> {

  List<ArticleModel> articles = [];

  List<SliderModel> slides = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    getSliderNews();
    getNews();
  }

  getNews()async{
    News newsClass = News();
    await newsClass.getNews();
    articles = newsClass.news;

    setState(() {
      _isLoading = false;
    });

  }
  getSliderNews()async{
    Sliders slider = Sliders();
    await slider.getSliderNews();
    slides = slider.sliders;
    setState(() {
      _isLoading = false;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All ${widget.allNews} News",style: TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.bold,
          color: Colors.black
        ),
        ),
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: ResponsiveBuilder(
        builder: (context,sizingInformation) {
          if (sizingInformation.deviceScreenType == DeviceScreenType.mobile) {
            return _isLoading?Center(
              child: SpinKitCubeGrid(
                color: Colors.red,
                size: 55,
              ),
            ):RefreshIndicator(
              color: Colors.red,
              backgroundColor: Colors.white,
              onRefresh: ()async{
                setState(() {
                  _isLoading = true;
                });

                await getSliderNews();
                await getNews();

                setState(() {
                  _isLoading = false;
                });
              },
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Container(
                      child: ListView.builder(
                          physics: ClampingScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: widget.allNews=='Breaking'?slides.length :articles.length,
                          itemBuilder: (context, index) {
                            if (widget.allNews == "Breaking") {
                              var data = slides[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: AllNews(
                                  image: data.urlToImage!,
                                  title: data.title!,
                                  description: data.description!,
                                  blogUrl: data.url!,
                                ),
                              );
                            } else {
                              var data = articles[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: AllNews(
                                  image: data.urlToImage!,
                                  title: data.title!,
                                  description: data.description!,
                                  blogUrl: data.url!,
                                ),
                              );
                            }
                          }
                      ),
                    )
                  ],
                ),
              ),
            );
          }
          return Container();
        }
      ),
    );
  }
}

class AllNews extends StatelessWidget {
  String image; String title; String description; String blogUrl;
  AllNews({super.key, required this.image,required this.title,required this.description,required this.blogUrl,});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoryNewsWebView(blogUrl: blogUrl)));
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: image,
                width: MediaQuery.of(context).size.width,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 7,),
            Text(title,style: TextStyle(
                color: Colors.red,
                fontSize: 18,
                fontWeight: FontWeight.bold
            ),
              maxLines: 2,
            ),
            SizedBox(height: 7,),
            Text(description,style: TextStyle(
              fontSize: 15,
            ),
              maxLines: 3,
            )
          ],
        ),
      ),
    );
  }
}
