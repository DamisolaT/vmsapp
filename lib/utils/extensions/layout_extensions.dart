// import '../enums/device_type.dart';
// import '../app/di/di_managers.dart';
import 'package:flutter/material.dart';
// ignore_for_file: non_constant_identifier_names


const double BASE_WIDTH = 390.0;  
const double BASE_HEIGHT = 800.0;


MediaQueryData get _mq => MediaQueryData.fromView(
  WidgetsBinding.instance.platformDispatcher.views.single,
);

double get _screenWidth => _mq.size.width;
double get _screenHeight => _mq.size.height;

extension Sizer on num {
  /// Responsive height
  double get h => (this / BASE_HEIGHT) * _screenHeight;

  /// Responsive width
  double get w => (this / BASE_WIDTH) * _screenWidth;

  /// Responsive font size
  double get sp => (this / BASE_WIDTH) * _screenWidth;
}

extension SizerBox on num {
  /// Responsive SizedBox height
  SizedBox get sh => SizedBox(height: h);

  /// Responsive SizedBox width
  SizedBox get sw => SizedBox(width: w);
}



// extension Sizer on int {
//   MediaQueryData get mq => MediaQueryData.fromView(WidgetsBinding.instance.platformDispatcher.views.single);

//   num get REF_HEIGHT => LayoutManager.size.figmaHeight!.toInt();

//   num get REF_WIDTH => LayoutManager.size.figmaWidth!.toInt();

//   num get PADDING_TOP => mq.padding.top;

//   num get STATUS_BAR => mq.padding.bottom;

//   num get DEVICE_HEIGHT => (mq.size.height - PADDING_TOP) - STATUS_BAR;

//   num get DEVICE_WIDTH => mq.size.width;

//   double get h => DEVICE_HEIGHT / (REF_HEIGHT / this);

//   double get w => DEVICE_WIDTH / (REF_WIDTH / this);

//   double get fsize => deviceType == DeviceType.WINDOWS ? w : h;
// }
