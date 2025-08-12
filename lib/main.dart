git
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:news_app/pages/splash_page.dart';

main(){
  runApp(MyApp());
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.white,
      statusBarColor: Colors.white
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: Colors.black,
        appBarTheme: AppBarTheme(
          color: Colors.white
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: SplashPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
