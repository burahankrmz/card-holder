import 'dart:async';

import 'package:cardholder/app/app.dart';
import 'package:cardholder/app/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runZonedGuarded(
    () async {
      await ScreenUtil.ensureScreenSize();
      WidgetsFlutterBinding.ensureInitialized();
      await initAppModule();
      runApp(const MyApp());
    },
    (Object error, StackTrace stack) {
      debugPrint('Uncaught zone error: $error');
      debugPrintStack(stackTrace: stack);
      // Crashlytics/Sentry burada çağrılır
    },
  );
}
