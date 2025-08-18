import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../util/app_util.dart';

class LanguageTranslator extends StatefulWidget {
  LanguageTranslator({Key? key, required this.title, required this.url})
      : super(key: key);
  String url;
  String title;
  @override
  _LanguageTranslatorState createState() => _LanguageTranslatorState();
}

class _LanguageTranslatorState extends State<LanguageTranslator> {
  final Completer<WebViewController> _controller =
      Completer<WebViewController>();

  // @override
  // void initState() {
  //   super.initState();
  //   // Enable hybrid composition.
  //   //if (Platform.isAndroid) WebView.platform = SurfaceAndroidWebView();
  //   // WebView.platform = SurfaceAndroidWebView();
  // }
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
      ..loadRequest(Uri.parse(languageTranlator));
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
              'Language Translator',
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
              //     WebView(
              //       initialUrl: languageTranlator,
              //   javascriptMode: JavascriptMode.unrestricted,
              //   onWebViewCreated: (WebViewController webViewController) {
              //     _controller.complete(webViewController);
              //   },
              //   onProgress: (int progress) {
              //     print('WebView is loading (progress : $progress%)');
              //   },
              //   javascriptChannels: <JavascriptChannel>{
              //     _toasterJavascriptChannel(context),
              //   },
              //   navigationDelegate: (NavigationRequest request) {
              //     if (request.url.startsWith(languageTranlator)) {
              //       print('blocking navigation to $request}');
              //       return NavigationDecision.prevent;
              //     }
              //     print('allowing navigation to $request');
              //     return NavigationDecision.navigate;
              //   },
              //   onPageStarted: (String url) {
              //     print('Page started loading: $url');
              //   },
              //   onPageFinished: (String url) {
              //     print('Page finished loading: $url');
              //   },
              //   gestureNavigationEnabled: true,
              //   backgroundColor: const Color(0x00000000),
              // ),
      
              WebViewWidget(controller: controller)),
    );

    // );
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
