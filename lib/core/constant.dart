import 'package:flutter/material.dart';

class SizeConstants {
  static double? screenWidth;
  static double? screenHeight;

  void init(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
  }
}

const kMainColor = Color(0xFF009478);

const kTitleWeight = FontWeight.w800;
const kSubtitleWeight = FontWeight.w500;
const kDateWeight = FontWeight.w500;
const kExpenseWeight = FontWeight.w600;
const kButtonsWeight = FontWeight.w500;

const kOnboardingFamily = 'PlusJakartaSans';
