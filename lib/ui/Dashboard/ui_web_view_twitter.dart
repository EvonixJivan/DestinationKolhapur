import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'dart:async';

class TwitterWebView extends StatefulWidget {
  String url;
  String title;
  TwitterWebView({Key? key, required this.title, required this.url})
      : super(key: key);

  @override
  State<TwitterWebView> createState() => _TwitterWebViewState();
}

class _TwitterWebViewState extends State<TwitterWebView> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();

  late final WebViewController controller;
  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
            print('WebView is loading (progress : $progress%)');
          },
          onPageStarted: (String url) {
            print('Page started loading: $url');
          },
          onPageFinished: (String url) {
            print('Page finished loading: $url');
          },
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            // if (request.url.startsWith(request.url)) {
            //   print('blocking navigation to $request}');
            //   return NavigationDecision.prevent;
            // }
            // if (request.url.startsWith(
            //     "https://twitter.com/destinationkop?s=11&t=i-B0MPieF5Q8jAYJMrZ9XQ")) {
            //   print('blocking navigation to $request}');
            //   return NavigationDecision.prevent;
            // }
            print('allowing navigation to $request');
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.btnTextColor,
            title: Text(
              widget.title,
              style: TextStyle(
                  color: AppColors.textColor, fontWeight: FontWeight.w600),
            ),
            centerTitle: true,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios,
                color: AppColors.textColor,
              ),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            bottom: PreferredSize(
                preferredSize: const Size.fromHeight(4.0),
                child: Container(
                  color: AppColors.btnPinkColor,
                  height: 4.0,
                )),
          ),
          body:
              //   WebView(
              //     initialUrl: 'https://twitter.com/destinationkop?s=11&t=i-B0MPieF5Q8jAYJMrZ9XQ',
              //     javascriptMode: JavascriptMode.unrestricted,
              //     onWebViewCreated: (WebViewController webViewController) {
              //       _controller.complete(webViewController);
              //     },
              //     onProgress: (int progress) {
              //       print('WebView is loading (progress : $progress%)');
              //     },
              //     javascriptChannels: <JavascriptChannel>{
              //       _toasterJavascriptChannel(context),
              //     },
              //     navigationDelegate: (NavigationRequest request) {
              //       if (request.url.startsWith(languageTranlator)) {
              //         print('blocking navigation to $request}');
              //         return NavigationDecision.prevent;
              //       }
              //       print('allowing navigation to $request');
              //       return NavigationDecision.navigate;
              //     },
              //     onPageStarted: (String url) {
              //       print('Page started loading: $url');
              //     },
              //     onPageFinished: (String url) {
              //       print('Page finished loading: $url');
              //     },
              //     gestureNavigationEnabled: true,
              //     backgroundColor: const Color(0x00000000),
              //   ),
              // );
              WebViewWidget(controller: controller)),
    );
  }
  // JavascriptChannel _toasterJavascriptChannel(BuildContext context) {
  //   return JavascriptChannel(
  //       name: 'Toaster',
  //       onMessageReceived: (JavascriptMessage message) {
  //         ScaffoldMessenger.of(context).showSnackBar(
  //           SnackBar(content: Text(message.message)),
  //         );
  //       });
  // }
}
