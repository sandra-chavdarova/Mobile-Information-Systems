import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'package:firebase_messaging/firebase_messaging.dart';

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static const int _notificationId = 2;

  Future<bool> initialize({required void Function() onRandomMealTap}) async {
    tzdata.initializeTimeZones();

    final localTimeZone = await FlutterTimezone.getLocalTimezone();

    print('Device timezone: ${localTimeZone.identifier}');

    tz.setLocalLocation(tz.getLocation(localTimeZone.identifier));

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
    );

    await _notifications.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (response) {
        if (response.payload == 'random_meal') {
          onRandomMealTap();
        }
      },
    );

    // FCM
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      final notification = message.notification;

      if (notification != null) {
        await _notifications.show(
          id: 3,
          title: notification.title ?? 'Meal Inspiration',
          body: notification.body ?? 'You have a new notification!',
          notificationDetails: _notificationDetails(),
          payload: 'random_meal',
        );
      }
    });

    // Tapping an FCM notification while the app is in the background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      onRandomMealTap();
    });

    // Tapping the FCM notification that launches the terminated app
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();

    //

    final androidPlugin = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidPlugin?.requestNotificationsPermission();

    final launchDetails = await _notifications
        .getNotificationAppLaunchDetails();

    return (launchDetails?.didNotificationLaunchApp ?? false) ||
        initialMessage != null;
  }

  NotificationDetails _notificationDetails() {
    const androidDetails = AndroidNotificationDetails(
      'recipe_reminder_channel',
      'Recipe reminders',
      channelDescription: 'Daily reminders to discover a new recipe!',
      importance: Importance.high,
      priority: Priority.high,
    );

    return const NotificationDetails(android: androidDetails);
  }

  Future<void> showTestNotification() async {
    await _notifications.show(
      id: 1,
      title: 'Meal Inspiration',
      body: 'Open the app and discover a new recipe!',
      notificationDetails: _notificationDetails(),
      payload: 'random_meal',
    );
  }

  Future<void> scheduleDailyReminder({int hour = 18, int minute = 39}) async {
    final now = tz.TZDateTime.now(tz.local);

    var scheduledDate = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    await _notifications.zonedSchedule(
      id: _notificationId,
      title: 'Recipe of the day!',
      body: 'Open Meal Inspiration and discover a new random recipe!',
      scheduledDate: scheduledDate,
      notificationDetails: _notificationDetails(),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: 'random_meal',
    );
  }

  Future<void> cancelDailyReminder() async {
    await _notifications.cancel(id: _notificationId);
  }

  Future<void> registerFCM() async {
    final messaging = FirebaseMessaging.instance;

    messaging.onRegistered.listen(
      (installationId) {
        print('Firebase Installation ID: $installationId');
      },
      onError: (error) {
        print('FCM registration error: $error');
      },
    );
  }
}
