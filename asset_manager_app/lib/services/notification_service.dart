import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import '../utils/constants.dart';

class NotificationService {
  static final NotificationService instance = NotificationService._init();
  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  NotificationService._init();

  Future<void> initialize() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _notifications.initialize(initializationSettings);

    await _createNotificationChannel();
  }

  Future<void> _createNotificationChannel() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'saving_plan_channel',
      '存钱计划提醒',
      description: '存钱计划截止提醒',
      importance: Importance.high,
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'saving_plan_channel',
      '存钱计划提醒',
      channelDescription: '存钱计划截止提醒',
      importance: Importance.high,
      priority: Priority.high,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      id,
      title,
      body,
      notificationDetails,
    );
  }

  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'saving_plan_channel',
      '存钱计划提醒',
      channelDescription: '存钱计划截止提醒',
      importance: Importance.high,
      priority: Priority.high,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      notificationDetails,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  Future<void> scheduleSavingPlanReminder({
    required int planId,
    required String planName,
    required DateTime deadline,
    required double currentAmount,
    required double targetAmount,
  }) async {
    final now = DateTime.now();
    final daysUntilDeadline = deadline.difference(now).inDays;

    if (daysUntilDeadline <= 7 && daysUntilDeadline > 0) {
      for (int i = 0; i <= daysUntilDeadline; i++) {
        final reminderDate = now.add(Duration(days: i));
        final notificationDate = DateTime(
          reminderDate.year,
          reminderDate.month,
          reminderDate.day,
          9,
          0,
        );

        if (notificationDate.isAfter(now)) {
          final remainingDays = deadline.difference(notificationDate).inDays;
          final remainingAmount = targetAmount - currentAmount;

          await scheduleNotification(
            id: planId * 100 + i,
            title: '「$planName」存钱计划提醒',
            body: remainingDays > 0
                ? '距离目标还有 $remainingDays 天，还差 ¥${remainingAmount.toStringAsFixed(2)}，加油！'
                : '今天是目标截止日！还差 ¥${remainingAmount.toStringAsFixed(2)}，加油完成目标！',
            scheduledDate: notificationDate,
          );
        }
      }
    }
  }

  Future<void> cancelSavingPlanReminders(int planId) async {
    for (int i = 0; i < 100; i++) {
      await cancelNotification(planId * 100 + i);
    }
  }
}
