import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService{
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  static late NotificationDetails platformChannelSpecifics;

  static const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('ic_launcher');

  static const DarwinInitializationSettings initializationSettingsDarwin = DarwinInitializationSettings();

  Future<void> init() async {

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Permission.notification.request();

      await FirebaseMessaging.instance.requestPermission();

      await _initLocalNotifications();
      await _createNotificationChannel();

      await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
        alert: false,
        badge: true,
        sound: true,
      );

      FirebaseMessaging.onBackgroundMessage(

        _firebaseMessagingBackgroundHandler,
      );

      FirebaseMessaging.onMessage.listen(_onForegroundMessage);

      FirebaseMessaging.onMessageOpenedApp.listen(_onMessageOpenedApp);

      _handleInitialMessage();
    });
  }

  Future<void> _initLocalNotifications() async {
    const InitializationSettings initializationSettings =
    InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (response) {
        print("data=>${response.payload}");
      },
    );

    const androidDetails = AndroidNotificationDetails(
      'default_channel_id',
      'Ditch it',
      channelDescription: 'Ditch it notification',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      icon: 'ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentSound: true,
      presentBadge: true,
    );

    platformChannelSpecifics = const NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
  }

  Future<void> _createNotificationChannel() async {
    const channel = AndroidNotificationChannel(
      'default_channel_id',
      'Ditch it',
      importance: Importance.max,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  @pragma('vm:entry-point')
  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
  }

  static Future<void> _onForegroundMessage(RemoteMessage message) async {
    _displayNotification(message);


  }

  static Future<void> _displayNotification(RemoteMessage message) async {
    await flutterLocalNotificationsPlugin.show(
      id: 0,
      title:  message.notification?.title ?? message.data['title'],
      body:  message.notification?.body ?? message.data['body'],
      notificationDetails:  platformChannelSpecifics,
      payload: message.data.toString(),

    );
  }

  static void _onMessageOpenedApp(RemoteMessage message) {
    print("messageDDD => ${message.toMap()}");

  }

  static Future<void> _handleInitialMessage() async {
    final message = await FirebaseMessaging.instance.getInitialMessage();
    if (message == null) return;

    await Future.delayed(const Duration(seconds: 1));

  }

  static Future<String?> getFirebaseToken() async{
    String? token = await  FirebaseMessaging.instance.getToken();
    print("fireBaseToken is:$token");
    return token;
  }
}