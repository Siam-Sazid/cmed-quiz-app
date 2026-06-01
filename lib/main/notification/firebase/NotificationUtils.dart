import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cmed_user_app_flutter/main/healthrecord/presentation/view/screening_report_list.dart';
import 'package:cmed_user_app_flutter/main/home/presentation/view/home_page.dart';
import 'package:cmed_user_app_flutter/main/notification/domain/dto/notification_dto.dart';
import 'package:cmed_user_app_flutter/main/notification/presentation/view/notification_details.dart'
    as n;
import 'package:cmed_user_app_flutter/main/notification/presentation/view/notification_list.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../healthrecord/presentation/view/lab_report_list.dart';
import '../../healthrecord/presentation/view/prescription_list.dart';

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

  var notification = NotificationDTO(
    id: getId(message),
    redirectToPath: getRedirectToPath(message),
    title: message.data['TITLE'],
    description: message.data['BODY'],
    type: message.data['TRIGGER'],
    titleIconUrl: message.data['imageUrl'],
  );
  showFlutterNotification(notification);
}

void handleRedirection(RemoteMessage message) {
  debugPrint(message.data.toString());

  var notification = NotificationDTO(
    id: getId(message),
    redirectToPath: getRedirectToPath(message),
    title: message.data['TITLE'],
    description: message.data['BODY'],
    type: message.data['TRIGGER'],
    titleIconUrl: message.data['imageUrl'],
  );

  Get.toNamed(n.NotificationDetails.PATH);
}

getId(RemoteMessage message) {
  var id;
  if (message.data.containsKey('BUNDLE_ID')) {
    id = message.data['BUNDLE_ID'];
  } else if (message.data.containsKey('PRESCRIPTION_ID')) {
    id = message.data['PRESCRIPTION_ID'];
  } else if (message.data.containsKey('PUSH_NOTIFICATION_ID')) {
    id = message.data['PUSH_NOTIFICATION_ID'];
  } else {
    id = Random().nextInt(99).toString();
  }
  return int.parse(id);
}

getRedirectToPath(RemoteMessage message) {
  var redirectToPath = NotificationList.PATH;
  if (message.data['TRIGGER'] == 'LAB_REPORT_UPLOAD') {
    redirectToPath = LabReportList.PATH;
  } else if (message.data['TRIGGER'] == 'PRESCRIPTION_CREATE') {
   // redirectToPath = PrescriptionList.PATH;
  } else if (message.data['TRIGGER'] == 'BUNDLE_CREATE') {
  // redirectToPath = ScreeningReportList.PATH;
  } else if (message.data.containsKey('PUSH_NOTIFICATION_ID')) {
    redirectToPath = NotificationList.PATH;
  }
  return redirectToPath;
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
        icon: '@mipmap/ic_launcher_round',
      ),
      iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
          interruptionLevel: InterruptionLevel.timeSensitive,
          subtitle: notification.subTitle),
    ),
    payload: jsonEncode(notification),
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
    importance: Importance.max,
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description:
        'This channel is used for important notifications.', // description
  );

  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  /// Create an Android Notification Channel.
  ///
  /// We use this channel in the `AndroidManifest.xml` file to override the
  /// default FCM channel to enable heads up notifications.
  if (Platform.isAndroid) {
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestPermission();

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  initNotificationCallBack();

  /// Update the iOS foreground notification presentation options to allow
  /// heads up notifications.
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  isFlutterLocalNotificationsInitialized = true;
}

Future<void> initNotificationCallBack() async {
  await flutterLocalNotificationsPlugin.initialize(
      InitializationSettings(
        android:
            const AndroidInitializationSettings('@mipmap/ic_launcher_round'),
        iOS: DarwinInitializationSettings(
            requestAlertPermission: true,
            requestBadgePermission: true,
            requestSoundPermission: true,
            notificationCategories: [
              DarwinNotificationCategory(
                'demoCategory',
                actions: <DarwinNotificationAction>[
                  DarwinNotificationAction.plain('id_1', 'Action 1'),
                  DarwinNotificationAction.plain(
                    'id_2',
                    'Action 2',
                    options: <DarwinNotificationActionOption>{
                      DarwinNotificationActionOption.destructive,
                    },
                  ),
                  DarwinNotificationAction.plain(
                    'id_3',
                    'Action 3',
                    options: <DarwinNotificationActionOption>{
                      DarwinNotificationActionOption.foreground,
                    },
                  ),
                ],
                options: <DarwinNotificationCategoryOption>{
                  DarwinNotificationCategoryOption.hiddenPreviewShowTitle,
                },
              )
            ],
            onDidReceiveLocalNotification:
                (int id, String? title, String? body, String? payload) async {
              await onSelectIosNotification(payload);
            }),
      ),
      onDidReceiveNotificationResponse: onSelectNotification,
      onDidReceiveBackgroundNotificationResponse: onSelectNotification);
}

@pragma('vm:entry-point')
Future<void> onSelectNotification(
    NotificationResponse notificationResponse) async {
  var notificationDTO =
      NotificationDTO.fromJson(jsonDecode(notificationResponse.payload!));
  if (notificationDTO.redirectToPath != null) {
    redirectToPath(notificationDTO.redirectToPath.toString());
  }
}

@pragma('vm:entry-point')
Future<void> onSelectIosNotification(String? payload) async {
  var notificationDTO = NotificationDTO.fromJson(jsonDecode(payload!));
  if (notificationDTO.redirectToPath != null) {
    redirectToPath(notificationDTO.redirectToPath.toString());
  }
}

redirectToPath(String path) {
  Future.delayed(Duration.zero, () async {
    Get.offAllNamed(HomePage.PATH);
    Future.delayed(Duration.zero, () async {
      Get.toNamed(path);
    });
  });
}
