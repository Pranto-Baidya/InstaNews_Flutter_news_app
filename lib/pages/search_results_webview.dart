

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class SearchResultWebView extends StatefulWidget {
  final String blogUrl;
  const SearchResultWebView({super.key, required this.blogUrl});

  @override
  State<SearchResultWebView> createState() => _SearchResultWebViewState();
}

class _SearchResultWebViewState extends State<SearchResultWebView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..loadRequest(Uri.parse(widget.blogUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.black),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text("Insta",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
            Text("News",style: TextStyle(color: Colors.red,fontWeight: FontWeight.bold,fontSize: 30),)
          ],
        ),
        scrolledUnderElevation: 0,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
