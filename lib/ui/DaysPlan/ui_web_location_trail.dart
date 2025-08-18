import 'dart:async';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../util/app_util.dart';

class LocationTrailsWebView extends StatefulWidget {
  LocationTrailsWebView({Key? key, required this.title, required this.url})
      : super(key: key);
  String url;
  String title;

  @override
  _LocationTrailsWebViewState createState() => _LocationTrailsWebViewState();
}

class _LocationTrailsWebViewState extends State<LocationTrailsWebView> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();

  // @override
  // void initState() {
  //   super.initState();
  //   // Enable hybrid composition.
  //   //if (Platform.isAndroid) WebView.platform = SurfaceAndroidWebView();
  // //  WebView.platform = SurfaceAndroidWebView();

  // }
  late final WebViewController controller;
  @override
  void initState() {
    print('G1---->${widget.url}');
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
            if (request.url.startsWith(request.url)) {
              print('blocking navigation to $request}');
              return NavigationDecision.prevent;
            }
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
              "Location Trail",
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
      //       WebView(
      //         initialUrl: widget.url,
      //         javascriptMode: JavascriptMode.unrestricted,
      //         onWebViewCreated: (WebViewController webViewController) {
      //           _controller.complete(webViewController);
      //         },
      //         onProgress: (int progress) {
      //           print('WebView is loading (progress : $progress%)');
      //         },
      //         javascriptChannels: <JavascriptChannel>{
      //           _toasterJavascriptChannel(context),
      //         },
      //         navigationDelegate: (NavigationRequest request) {
      //           if (request.url.startsWith(request.url)) {
      //             print('blocking navigation to $request}');
      //             return NavigationDecision.prevent;
      //           }
      //           print('allowing navigation to $request');
      //           return NavigationDecision.navigate;
      //         },
      //         onPageStarted: (String url) {
      //           print('Page started loading: $url');
      //         },
      //         onPageFinished: (String url) {
      //           print('Page finished loading: $url');
      //         },
      //         gestureNavigationEnabled: true,
      //         backgroundColor: const Color(0x00000000),
      //       ),
      // //    floatingActionButton: favoriteButton(),
      //     );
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
