import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/network_util.dart';
import 'package:webview_flutter/webview_flutter.dart';

class KolhapurDistrictMap extends StatefulWidget {
  String url;
  String title;
  KolhapurDistrictMap({Key? key, required this.title, required this.url})
      : super(key: key);

  @override
  State<KolhapurDistrictMap> createState() => _KolhapurDistrictMapState();
}

class _KolhapurDistrictMapState extends State<KolhapurDistrictMap> {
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
      // ..loadRequest(Uri.parse(
      //     'https://democheck.in/kolhapur_tourism/kolhapur-district-tourism-map-1-scaled.jpg'));
      ..loadRequest(
          Uri.parse('${base_url_main}kolhapur-district-tourism-map-1-scaled.jpg'));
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
                  color: AppColors.textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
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
              //   initialUrl:
              //       'https://democheck.in/kolhapur_tourism/kolhapur-district-tourism-map-1-scaled.jpg',
              //   onPageFinished: (value) {
              //     setState(() {
              //       print("====your page is load");
              //     });
              //   },
              // ));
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
