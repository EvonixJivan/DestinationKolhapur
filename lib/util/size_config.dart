import 'package:flutter/material.dart';

class SizeConfig {
  static double screenWidth = 1080;
  static double screenHeight = 1920;
  static double _blockWidth = 0;
  static double _blockHeight = 0;

  static double? textMultiplier;
  static double? imageSizeMultiplier;
  static double heightMultiplier = screenHeight / 100;
  static double widthMultiplier = screenWidth / 100;
  static bool isPortrait = true;
  static bool isMobilePortrait = false;

  static double cardWidth = screenWidth / 1.68;
  static double cardHeight = screenHeight / 2;

  void init(BoxConstraints constraints, Orientation orientation) {
    if (orientation == Orientation.portrait) {
      screenWidth = constraints.maxWidth;
      screenHeight = constraints.maxHeight;
      isPortrait = true;
      if (screenWidth < 450) {
        isMobilePortrait = true;
      }
    } else {
      screenWidth = constraints.maxHeight;
      screenHeight = constraints.maxWidth;
      isPortrait = false;
      isMobilePortrait = false;
    }

    _blockWidth = screenWidth / 100;
    _blockHeight = screenHeight / 100;

    textMultiplier = _blockHeight;
    imageSizeMultiplier = _blockWidth;
    heightMultiplier = _blockHeight;
    widthMultiplier = _blockWidth;

    print(screenWidth);
    print('textMultiplier $textMultiplier');
    print('imageSizeMultiplier $imageSizeMultiplier');
    print('heightMultiplier $heightMultiplier');
    print('widthMultiplier $widthMultiplier');
  }
}
