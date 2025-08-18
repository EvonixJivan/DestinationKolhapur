import 'package:flutter/material.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PDFShowScreen extends StatefulWidget {
  const PDFShowScreen({Key? key}) : super(key: key);

  @override
  _PDFScreenState createState() => _PDFScreenState();
}

class _PDFScreenState extends State<PDFShowScreen> {
  @override
  Widget build(BuildContext context) {
    return  SafeArea(
        top: false,
        bottom: true,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.btnPinkColor,
          title: const Text(
            "Document",
            // style: TextStyle(color: Colors.black),
          ),
        ),
        body: Container(
          margin: const EdgeInsets.only(top: 100, left: 10, right: 10),
          child: SfPdfViewer.asset(
            'assets/pdf/Padbhramanti Marg L.Scape.pdf',
          ),
        ),
      ),
    );
  }
}
