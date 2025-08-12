

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:lottie/lottie.dart';
import 'package:news_app/models/search_news_model.dart';
import 'package:news_app/pages/search_results_webview.dart';
import 'package:news_app/services/search_news_data.dart';
import 'package:responsive_builder/responsive_builder.dart';

class SearchNews extends StatefulWidget {
  const SearchNews({super.key});

  @override
  State<SearchNews> createState() => _SearchNewsState();
}

class _SearchNewsState extends State<SearchNews> {
  
  final TextEditingController _searchController = TextEditingController();
  
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  List<Articles> searchArticles = [];

  bool _inProgress = false;

  bool _hasSearched = false;

  Future<void> searchResult(String query) async {
    setState(() {
      _inProgress = true;
      _hasSearched = true;
    });

    try {
      List<Articles> articles = await ApiService.searchNews(query);
      setState(() {
        searchArticles = articles;
        _inProgress = false;
      });
    } catch (e) {
      print("Error fetching search results: $e");
      setState(() {
        _inProgress = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       title: Text("Search News",style: TextStyle(color: Colors.black,fontSize: 25,fontWeight: FontWeight.bold),),
       elevation: 0,
       scrolledUnderElevation: 0,
     ),
      body: ResponsiveBuilder(
        builder: (context,sizingInformation) {
          if (sizingInformation.deviceScreenType == DeviceScreenType.mobile) {
            return _inProgress? Center(
              child: SpinKitCubeGrid(
                color: Colors.red,
                size: 55,
              ),
            ):Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Material(
                        elevation: 3,
                        //borderRadius: BorderRadius.circular(10),
                        child: TextFormField(
                          autocorrect: true,
                          controller: _searchController,
                          validator: (value){
                            if(value!.isEmpty){
                              return "Please Type Something, Eg : Music";
                            }
                            return null;
                          },
                          cursorColor: Colors.black,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey.shade200,
                            suffixIcon: Icon(Icons.search,color: Colors.black,),
                            hintText: 'Search For Any News',
                            hintStyle: TextStyle(color: Colors.black54,fontWeight: FontWeight.w400),
                            border: OutlineInputBorder(
                                borderSide: BorderSide.none
                            ),
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide.none
                            ),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide.none
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide.none
                            ),
                            errorBorder: OutlineInputBorder(
                                borderSide: BorderSide.none
                            ),
                          ),
                          onFieldSubmitted: (query){
                            if(_formKey.currentState!.validate()){
                              searchResult(query);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Expanded(
                      child: _hasSearched?(
                          searchArticles.isEmpty?
                          Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Lottie.asset('assets/sad.json',width: 160,height: 160,fit: BoxFit.cover),
                                SizedBox(height: 20,),
                                Text("Oops!! No News Found",style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 25
                                ),
                                )
                              ]
                          ): ListView.builder(
                              itemCount: searchArticles.length,
                              itemBuilder: (context,index){
                                var data = searchArticles[index];
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: SearchResultTile(
                                      image: data.urlToImage!,
                                      title: data.title!,
                                      description: data.description!,
                                      blogUrl: data.url!
                                  ),
                                );
                              }
                          )
                      ):Container()
                  )
                ],
              ),
            );
          }
          return Container();
        }
      ),
    );
  }
}

class SearchResultTile extends StatelessWidget {
  String image; String title; String description; String blogUrl;
  SearchResultTile({super.key, required this.image,required this.title,required this.description,required this.blogUrl,});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>SearchResultWebView(blogUrl: blogUrl)));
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
                      imageUrl: image,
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

