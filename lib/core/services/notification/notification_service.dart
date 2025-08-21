import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;
import 'package:permission_handler/permission_handler.dart';
import 'package:android_intent_plus/android_intent.dart';

// class NotificationService {
//   NotificationService._();
//   static late AndroidNotificationChannel _channel;
//   static late FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;
//
//   static FlutterLocalNotificationsPlugin get notificationPlugin =>
//       _flutterLocalNotificationsPlugin;
//
//   static const AndroidInitializationSettings _androidSettings =
//   AndroidInitializationSettings('@mipmap/ic_launcher');
//
//   static const DarwinInitializationSettings _iOSSettings =
//   DarwinInitializationSettings(
//     defaultPresentAlert: true,
//     requestAlertPermission: true,
//     requestBadgePermission: true,
//     requestSoundPermission: true,
//     defaultPresentSound: true,
//     defaultPresentBadge: true,
//   );
//
//   static Future init() async {
//     await _initializeSettings();
//     await _requestPermissions();
//   }
//
//   static Future<void> _requestPermissions() async {
//     if (await Permission.notification.isDenied) {
//       await Permission.notification.request();
//     }
//     await _flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         IOSFlutterLocalNotificationsPlugin>()
//         ?.requestPermissions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//   }
//
//   static Future<void> _initializeSettings() async {
//     _channel = const AndroidNotificationChannel(
//       'high_importance_channel',
//       'High Importance Notifications',
//       importance: Importance.high,
//       enableVibration: true,
//       playSound: true,
//       showBadge: true,
//       enableLights: true,
//     );
//
//     _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//     await _flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(_channel);
//
//     await _flutterLocalNotificationsPlugin.initialize(
//       const InitializationSettings(
//         android: _androidSettings,
//         iOS: _iOSSettings,
//       ),
//     );
//   }
//
//   /// Darhol notification
//   static Future<void> showInstantNotification({
//     required int id,
//     required String title,
//     required String body,
//   }) async {
//     await _flutterLocalNotificationsPlugin.show(
//       id,
//       title,
//       body,
//       NotificationDetails(
//         iOS: const DarwinNotificationDetails(
//           presentSound: true,
//           presentAlert: true,
//         ),
//         android: AndroidNotificationDetails(
//           _channel.id,
//           _channel.name,
//           importance: Importance.max,
//           priority: Priority.high,
//           playSound: true,
//         ),
//       ),
//     );
//   }
//
//   /// Scheduled notification
//   static Future<void> scheduleNotification({
//     required int id,
//     required String title,
//     required String body,
//     required DateTime scheduledDate,
//   }) async {
//     tz.initializeTimeZones();
//     final location = tz.getLocation("Asia/Tashkent");
//     final tzDateTime = tz.TZDateTime.from(scheduledDate, location);
//
//     await _flutterLocalNotificationsPlugin.zonedSchedule(
//       id,
//       title,
//       body,
//       tzDateTime,
//       NotificationDetails(
//         iOS: const DarwinNotificationDetails(
//           presentSound: true,
//           presentAlert: true,
//         ),
//         android: AndroidNotificationDetails(
//           _channel.id,
//           _channel.name,
//           importance: Importance.max,
//           priority: Priority.high,
//           playSound: true,
//         ),
//       ),
//       androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//     );
//   }
//
//   /// Cancel notification by ID
//   static Future<void> cancelNotification(int id) async {
//     await _flutterLocalNotificationsPlugin.cancel(id);
//   }
// }

class NotificationService {
  NotificationService._();
  static late AndroidNotificationChannel _channel;
  static late FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;

  static FlutterLocalNotificationsPlugin get notificationPlugin =>
      _flutterLocalNotificationsPlugin;

  static const AndroidInitializationSettings _androidSettings =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  static const DarwinInitializationSettings _iOSSettings =
  DarwinInitializationSettings(
    defaultPresentAlert: true,
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
    defaultPresentSound: true,
    defaultPresentBadge: true,
  );

  static Future init() async {
    await _initializeSettings();
    await _requestPermissions();
    //await requestExactAlarmPermission();
  }

  static Future<void> _requestPermissions() async {
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  /// 🔑 EXACT ALARM permission ochadigan method
  static Future<void> requestExactAlarmPermission() async {
    final intent = AndroidIntent(
      action: 'android.settings.REQUEST_SCHEDULE_EXACT_ALARM',
      package: 'com.example.to_do_app',
    );
    await intent.launch();
  }

  static Future<void> _initializeSettings() async {
    _channel = const AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      importance: Importance.high,
      enableVibration: true,
      playSound: true,
      showBadge: true,
      enableLights: true,
    );

    _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    await _flutterLocalNotificationsPlugin.initialize(
      const InitializationSettings(
        android: _androidSettings,
        iOS: _iOSSettings,
      ),
    );
  }

  /// Darhol notification
  static Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    await _flutterLocalNotificationsPlugin.show(
      id,
      title,
      body,
      NotificationDetails(
        iOS: const DarwinNotificationDetails(
          presentSound: true,
          presentAlert: true,
        ),
        android: AndroidNotificationDetails(
          _channel.id,
          _channel.name,
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
        ),
      ),
    );
  }

  /// Scheduled notification
  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    tz.initializeTimeZones();
    final location = tz.getLocation("Asia/Tashkent");
    final tzDateTime = tz.TZDateTime.from(scheduledDate, location);

    try {
      await _flutterLocalNotificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        tzDateTime,
        NotificationDetails(
          iOS: const DarwinNotificationDetails(
            presentSound: true,
            presentAlert: true,
          ),
          android: AndroidNotificationDetails(
            _channel.id,
            _channel.name,
            importance: Importance.max,
            priority: Priority.high,
            playSound: true,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      );
    } catch (e) {
      // Agar foydalanuvchi ruxsat bermagan bo‘lsa shu joyda xato ushlanadi
      debugPrint("Exact alarm permission kerak: $e");
      await requestExactAlarmPermission(); // 🔑 O‘sha settings oynasini ochamiz
    }
  }

  /// Cancel notification by ID
  static Future<void> cancelNotification(int id) async {
    await _flutterLocalNotificationsPlugin.cancel(id);
  }
}
