

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:news_app/pages/category_news_webView.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../models/show_category_model.dart';
import '../services/show_category_news.dart';

class CategoryNews extends StatefulWidget {
  String categoryName;
  CategoryNews({super.key, required this.categoryName});

  @override
  State<CategoryNews> createState() => _CategoryNewsState();
}

class _CategoryNewsState extends State<CategoryNews> {

  List<ShowCategoryModel> categoryNews = [];

  bool _isLoading = true;

  @override
  void initState() {
    getCategoryNews();
    super.initState();
  }

  getCategoryNews()async{
    ShowCategoryNews newsOfCategory = ShowCategoryNews();
    await newsOfCategory.getCategoryNews(widget.categoryName);
    categoryNews = newsOfCategory.categoryNewsFromApi;

    setState(() {
      _isLoading = false;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: Text("${widget.categoryName} News",style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 25),),
          elevation: 0,
          scrolledUnderElevation: 0,
    ),
      body: ResponsiveBuilder(
        builder: (context,sizingInformation) {
          if (sizingInformation.deviceScreenType == DeviceScreenType.mobile) {
            return _isLoading? Center(
              child: SpinKitCubeGrid(
                color: Colors.red,
                size: 55,
              ),
            ):RefreshIndicator(
              color: Colors.red,
              backgroundColor: Colors.white,
              onRefresh: ()async{
                setState(() {
                  _isLoading =true;
                });
                await getCategoryNews();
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
                          itemCount: categoryNews.length,
                          itemBuilder: (context,index){
                            var data = categoryNews[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: ShowCategory(
                                image: data.urlToImage!,
                                title: data.title!,
                                description: data.description!,
                                blogUrl: data.url!,
                              ),
                            );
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

class ShowCategory extends StatelessWidget {
  String image; String title; String description; String blogUrl;
   ShowCategory({super.key, required this.image,required this.title,required this.description,required this.blogUrl,});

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

