import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../screens/notification_screen/notification_screen.dart';

class NotificationUtil {
  static final FlutterLocalNotificationsPlugin
  _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  static final navigatorKey = GlobalKey<NavigatorState>();

  static const channel = AndroidNotificationChannel(
    "FINANCIAL_FAMILIA_CHANNEL_ID",
    "FINANCIAL_FAMILIA_CHANNEL_NAME",
    description: "FINANCIAL_FAMILIA_CHANNEL_DESCRIPTION",
    importance: Importance.max,
  );

  //
  // MARK: SETUP
  //

  static Future<void> initialize() async {
    await requestNotificationPermissions();
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
    DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (response) {
        debugPrint("📩 Notification tapped payload: ${response.payload}");
        if (response.payload != null) {
          try {
            final data = jsonDecode(response.payload!);
            debugPrint("📦 Decoded: $data");
            handleNotificationTap(data);
          } catch (e) {
            debugPrint("❌ Payload decode error: $e");
          }
        }
      },
    );

    FirebaseMessaging.onMessage.listen((message) {
      print("nnotif${message.notification}");
      print("nnotif${message.notification?.title}");
      print("nnotif${message.notification?.body}");
      print("nnotif${message.data}");
      if (message.notification == null) return;
      showNotification(
        title: message.notification?.title ?? "",
        body: message.notification?.body ?? "",
        payload: message.data,
      );
    });

    FirebaseMessaging.onBackgroundMessage((message) async {
      if (message.notification == null) return;
      showNotification(
        title: message.notification?.title ?? "",
        body: message.notification?.body ?? "",
        payload: message.data,
      );
    });
  }

  static Future<void> requestNotificationPermissions() async {
    // Request iOS permissions
    await requestIOSPermissions();

    // Request Android permissions (for Android 13+)
    await requestAndroidPermissions();

    // Request Firebase Messaging permissions
    await requestFirebaseMessagingPermissions();
  }

  static Future<void> requestIOSPermissions() async {
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  static Future<void> requestAndroidPermissions() async {
    // For Android 13+ (API level 33+), we need to request notification permission
    // This is handled by the flutter_local_notifications plugin automatically
    // but we can also request it explicitly if needed
    await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  static Future<void> requestFirebaseMessagingPermissions() async {
    // Request Firebase Messaging permissions
    NotificationSettings settings =
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    print('User granted permission: ${settings.authorizationStatus}');
  }

  static Future<bool> checkNotificationPermissions() async {
    // Check if notifications are enabled
    bool? isEnabled = await _flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.areNotificationsEnabled();

    return isEnabled ?? false;
  }

  //
  // MARK: SHOW
  //

  static Future<void> showNotification({
    required String title,
    required String body,
    required Map<String, dynamic> payload,
  }) async {
    AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: channel.importance,
      priority: Priority.max,
      icon: '@mipmap/ic_launcher',
    );


    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
    DarwinNotificationDetails();

    NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    await _flutterLocalNotificationsPlugin.show(
      1,
      title,
      body,
      platformChannelSpecifics,
      payload: jsonEncode(payload),
    );
  }

  static void handleNotificationTap(Map<String, dynamic> payload) {
    print("payload::::: $payload");
    Get.toNamed(NotificationScreen.name);
    return;
    switch (payload['type']) {
      case 'circle_pay_in':
      case 'circle_pay_out':
      case 'Invite':
      Get.toNamed(NotificationScreen.name);
      break;

      case 'poll':
        navigatorKey.currentState?.pushNamed(
          '/poll',
          arguments: {
            'circleId': payload['circleId'],
            'pollId': payload['pollId'],
          },
        );
        break;

      case 'message':
        navigatorKey.currentState?.pushNamed(
          '/messages',
          arguments: {
            'circleId': payload['circleId'],
            'chatId': payload['chatId'],
          },
        );
        break;

      case 'report':
        navigatorKey.currentState?.pushNamed('/home');
        break;

      default:
        print("Unknown notification type: ${payload['type']}");
    }
  }

}
