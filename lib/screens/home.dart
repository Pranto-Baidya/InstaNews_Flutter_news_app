
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/models/show_category_model.dart';
import 'package:news_app/models/slider_model.dart';
import 'package:news_app/pages/article_webView.dart';
import 'package:news_app/pages/carousel_webView.dart';
import 'package:news_app/pages/category_news.dart';
import 'package:news_app/pages/search_news.dart';
import 'package:news_app/pages/view_all_news.dart';
import 'package:news_app/services/news.dart';
import 'package:news_app/services/slider_data.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../services/category_data.dart';

class Home extends StatefulWidget {
  Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  List<CategoryModel> categories = [];

  List<ShowCategoryModel> categoryNews = [];

  List<SliderModel> slides = [];

  int activeIndex = 0;

  bool _isLoading = true;

  List<ArticleModel> articles = [];

  @override
  void initState() {
    super.initState();
    categories = getCategories();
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
        title: Row(
          children: [
            Text("Insta",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            Text("News",style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,fontSize: 30),)
          ],
        ),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchNews()));
                },
                icon: Icon(Icons.search,size: 30,color: Colors.black,)
            ),
          )
        ],
        scrolledUnderElevation: 0,
      ),
      body: ResponsiveBuilder(
        builder: (context, sizingInformation){
          if (sizingInformation.deviceScreenType == DeviceScreenType.mobile) {
            return _isLoading? Center(
              child: SpinKitCubeGrid(
                color: Colors.red,
                size: 55,
              ),
            )
                :RefreshIndicator(
              color: Colors.red,
              backgroundColor: Colors.white,
              onRefresh: ()async{
                setState(() {
                  _isLoading = true;
                });
                await getNews();
                await getSliderNews();
                setState(() {
                  _isLoading = false;
                });
              },
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Text("News By Category",style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.bold),),
                    ),
                    const SizedBox(height: 20,),
                    Container(
                      margin: EdgeInsets.only(right: 10),
                      height: 70,
                      child: ListView.builder(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length,
                          itemBuilder: (context,index){
                            return CategoryTile(
                              image: categories[index].image,
                              categoryName: categories[index].categoryName,
                            );
                          }
                      ),
                    ),
                    const SizedBox(height: 10,),
                    Padding(
                      padding: const EdgeInsets.only(left: 10,right: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Breaking News",style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.bold),),
                          TextButton(
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewAllNews(allNews: "Breaking")));
                              },
                              child: Text("View All",style: TextStyle(color: Colors.red,fontSize: 18,fontWeight: FontWeight.w500),)
                          )

                        ],
                      ),
                    ),
                    const SizedBox(height: 10,),
                    CarouselSlider.builder(
                      itemCount: slides.length,
                      itemBuilder: (context,index,blogUrl){
                        final result = slides[index];
                        return buildImage(
                            result.urlToImage.toString(),
                            result.url!,
                            result.title.toString()
                        );
                      },
                      options: CarouselOptions(
                          height: 250,
                          enlargeCenterPage: true,
                          enlargeStrategy: CenterPageEnlargeStrategy.height,
                          autoPlay: true,
                          //scrollPhysics: ClampingScrollPhysics(),
                          onPageChanged: (index, _){
                            setState(() {
                              activeIndex = index;
                            });
                          }
                      ),
                    ),
                    const SizedBox(height: 30,),
                    Center(
                        child: buildIndicator()
                    ),
                    const SizedBox(height: 20,),
                    Padding(
                      padding: const EdgeInsets.only(left: 10,right: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Trending News",style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.bold),),
                          TextButton(
                              onPressed: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>ViewAllNews(allNews: "Trending")));
                              },
                              child: Text("View All",style: TextStyle(color: Colors.red,fontSize: 18,fontWeight: FontWeight.w500),)
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 10,),
                    Container(
                      child: ListView.builder(
                          physics: ClampingScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: articles.length,
                          itemBuilder: (context,index){
                            var data = articles[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: BlogTile(
                                  blogUrl: data.url!,
                                  imageUrl: data.urlToImage!,
                                  title: data.title!,
                                  description: data.description!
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
  Widget buildImage(String urlImage, String blogUrl, String name)=>
      GestureDetector(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>CarouselWebView(blogUrl: blogUrl)));
        },
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 5),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: CachedNetworkImage(
                    imageUrl: urlImage,
                    fit: BoxFit.cover,
                    height: 250,
                    width: MediaQuery.of(context).size.width
                ),

            ),
              Container(
                padding: EdgeInsets.only(left: 10),
                margin: EdgeInsets.only(top: 160),
                height: 250,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Colors.black26,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10)
                  )
                ),
                child: Center(
                  child: Text(
                    name,
                    style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                    maxLines: 2,
                  ),
                ),
              )
            ]
          ),
        ),
      );
  Widget buildIndicator()=> AnimatedSmoothIndicator(
      activeIndex: activeIndex,
      count: slides.length,
      effect: ExpandingDotsEffect(
        dotColor: Colors.black,
        dotHeight: 10,
        dotWidth: 10,
        activeDotColor: Colors.red,
      ) ,
    );

}

class CategoryTile extends StatelessWidget {
  final image, categoryName;
  const CategoryTile({super.key, this.image, this.categoryName});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>CategoryNews(categoryName: categoryName)));
      },
      child: Container(
        margin: EdgeInsets.only(left: 10),
        child: Stack(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(image, width: 120, height: 60,fit: BoxFit.cover,)
            ),
            Container(
              width: 120,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(6)
              ),
              child: Center(
                child: Text(categoryName,style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500,fontSize: 14),),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class BlogTile extends StatelessWidget {
  String imageUrl; String title; String description; String blogUrl;
  BlogTile({super.key, required this.imageUrl,required this.title,required this.description,required this.blogUrl});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=> ArticleWebView(blogUrl: blogUrl)));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Material(
          color: Colors.grey.shade50,
          elevation: 3,
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                        imageUrl: imageUrl,
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                    )
                ),
                SizedBox(width: 10,),
                Column(
                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width/2,
                      child: Text(
                        title,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 17,
                            fontWeight: FontWeight.w500
                        ),
                        maxLines: 2,
                      ),
                    ),
                    SizedBox(height: 7,),
                    Container(
                      width: MediaQuery.of(context).size.width/2,
                      child: Text(
                        description,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w400
                        ),
                        maxLines: 3,
                      ),
                    ),
                  ],
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}


