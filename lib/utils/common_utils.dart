import 'package:flutter/foundation.dart';

printLog({String title = "", required String message}) {
  if (kDebugMode) {
    print("\nweather app Log = $title: \n$message\n");
  }
}