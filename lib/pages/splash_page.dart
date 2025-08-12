

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:news_app/screens/home.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3),
            ()=>Navigator.pushReplacement(context,
            MaterialPageRoute(builder:
                (context) =>
                Home()
            )
        )
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
           Row(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Text("Insta",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 50),),
               Text("News",style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,fontSize: 50),)
             ],
           ),
           SizedBox(height: 10,),
           Text("News From Around The World For You",style: TextStyle(
             color: Colors.black54,
             fontSize: 18
           ),)
         ],
       )
    );
  }
}
