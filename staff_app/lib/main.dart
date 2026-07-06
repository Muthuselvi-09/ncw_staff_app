import 'package:flutter/material.dart';
import 'app.dart';

void main() {
  FlutterError.onError = (FlutterErrorDetails details) {
    print('CUSTOM_ERROR: ${details.exception}\nSTACK_TRACE:\n${details.stack}');
  };
  runApp(const StaffApp());
}

