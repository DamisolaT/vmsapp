import 'package:flutter/cupertino.dart';

extension ContextExt on BuildContext {
  ///media query
  double get maxHeight => MediaQuery.of(this).size.height;

  double get maxWidth => MediaQuery.of(this).size.width;
}


