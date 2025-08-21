import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:to_do_app/core/services/notification/notification_service.dart';
import 'package:to_do_app/core/utils/system_bar.dart';
import 'package:to_do_app/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  debugRepaintRainbowEnabled = false;
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemBar.setOverlayStyle();
  await NotificationService.init();
  runApp(MyApp(),);
}

