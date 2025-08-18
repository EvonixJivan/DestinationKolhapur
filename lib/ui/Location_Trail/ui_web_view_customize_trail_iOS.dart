import 'dart:async';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../util/app_util.dart';

class CustomizeTrailWebViewIOS extends StatefulWidget {
  String url;
  String title;
  CustomizeTrailWebViewIOS({Key? key, required this.title, required this.url})
      : super(key: key);

  @override
  State<CustomizeTrailWebViewIOS> createState() =>
      _CustomizeTrailWebViewIOSState();
}

class _CustomizeTrailWebViewIOSState extends State<CustomizeTrailWebViewIOS> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();

  late final WebViewController controller;
  @override
  void initState() {
    // TODO: implement initState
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
            // if (request.url.startsWith(languageTranlator)) {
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
              'Location Trail',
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
              //  WebView(
              //   initialUrl: Uri.encodeFull(widget.url),
              //   javascriptMode: JavascriptMode.unrestricted,
      
              //   // initialUrl: Uri.encodeFull(
              //   //   "https://democheck.in/kolhapur_tourism/map-route.php?lat=18.6001745&long=73.7632472&station=[{lat:15.817230289896386,lng:74.04505035429091},{lat:15.90255,lng:74.38436},{lat:16.6474491157622,lng:74.38288433501447}]"),
              //   onPageFinished: (value) {
              //     setState(() {
              //       print("====your page is load");
              //       print(widget.url);
              //       print("====your page is load");
              //     });
              //   },
              //   onWebResourceError: (WebResourceError error) {
              //     print("WebresourceError occured! $error");
              //   },
              // ));
              WebViewWidget(controller: controller)),
    );
  }
}
