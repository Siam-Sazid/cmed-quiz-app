import 'dart:convert';
import 'dart:io';

import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;

/// Message route arguments.
class MessageArguments {
  /// The RemoteMessage
  final RemoteMessage message;

  /// Whether this message caused the application to open.
  final bool openedApplication;

  // ignore: public_member_api_docs
  MessageArguments(this.message, this.openedApplication);
}

void processNotification(RemoteMessage message) {
  debugPrint(message.data.toString());
  var measurementNotification = NotificationDTO(
    title: message.data['title'],
    description: message.data['message'],
    type: message.data['type'],
    titleIconUrl: message.data['imageUrl'],
  );
  var notification = NotificationDTO(
    id: int.parse(message.data['PUSH_NOTIFICATION_ID'] ?? '-1'),
    title: message.data['TITLE'],
    description: message.data['BODY'],
    titleIconUrl: message.data['IMAGE_URL'],
  );

  if (notification.id == -1) {
    showFlutterNotification(measurementNotification);
  } else {
    showFlutterNotification(notification);
  }
}

Future<String?> networkImageToBase64(String? imageUrl) async {
  http.Response response = await http.get(Uri.parse(imageUrl!));
  final bytes = response.bodyBytes;
  return base64Encode(bytes);
}

void showFlutterNotification(NotificationDTO notification) {
  // AndroidBitmap<Object>? androidBitmap;
  // networkImageToBase64(notification.titleIconUrl).then((value) => androidBitmap = ByteArrayAndroidBitmap.fromBase64String(value!));
  flutterLocalNotificationsPlugin.show(
    notification.id ?? 0,
    notification.title,
    notification.description,
    NotificationDetails(
      android: AndroidNotificationDetails(
        channel.id,
        channel.name,
        channelDescription: channel.description,
        channelShowBadge: true,
        //      one that already exists in example app.
        icon: 'ic_notification',
      ),
      iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
          interruptionLevel: InterruptionLevel.timeSensitive,
          subtitle: notification.subTitle),
    ),
  );
}

/// Create a [AndroidNotificationChannel] for heads up notifications
late AndroidNotificationChannel channel;

bool isFlutterLocalNotificationsInitialized = false;

/// Initialize the [FlutterLocalNotificationsPlugin] package.
late FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin;

Future<void> setupFlutterNotifications() async {
  if (isFlutterLocalNotificationsInitialized) {
    return;
  }
  channel = const AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications', // title
      description:
          'This channel is used for important notifications.', // description
      importance: Importance.high,
      enableVibration: true,
      playSound: true);

  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  /// Create an Android Notification Channel.
  ///
  /// We use this channel in the `AndroidManifest.xml` file to override the
  /// default FCM channel to enable heads up notifications.
  if (Platform.isAndroid) {
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  // if (settings.authorizationStatus == AuthorizationStatus.authorized) {
  //   print('User granted permission');
  // } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
  //   print('User granted provisional permission');
  // } else {
  //   print('User declined or has not accepted permission');
  // }

  /// Update the iOS foreground notification presentation options to allow
  /// heads up notifications.
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  isFlutterLocalNotificationsInitialized = true;
}
