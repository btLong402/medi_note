import 'dart:async';
import 'dart:developer';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:injectable/injectable.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import 'package:medi_note/core/constants/task_repeat_interval.dart';

const AndroidNotificationChannel _androidReminderChannel =
    AndroidNotificationChannel(
      'task_reminders',
      'Task Reminders',
      description: 'Notifications for scheduled patient tasks',
      importance: Importance.max,
    );

const RawResourceAndroidNotificationSound _androidAlarmSound =
    RawResourceAndroidNotificationSound('task_alarm');

@lazySingleton
class ReminderScheduler {
  ReminderScheduler(this._notifications);

  final FlutterLocalNotificationsPlugin _notifications;
  bool _initialized = false;
  bool _timezoneInitialized = false;

  Future<void> ensureInitialized() async {
    if (_initialized) {
      return;
    }

    const androidInit = AndroidInitializationSettings('@mipmap/launcher_icon');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      requestCriticalPermission: true,
    );
    const macInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      requestCriticalPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidInit,
      iOS: iosInit,
      macOS: macInit,
    );

    await _notifications.initialize(initSettings);
    await _configureTimezone();

    final androidImpl = _notifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (androidImpl != null) {
      await androidImpl.createNotificationChannel(_androidReminderChannel);
    }

    final iosImpl = _notifications
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    if (iosImpl != null) {
      await iosImpl.requestPermissions(alert: true, badge: true, sound: true);
    }

    final macImpl = _notifications
        .resolvePlatformSpecificImplementation<
          MacOSFlutterLocalNotificationsPlugin
        >();
    if (macImpl != null) {
      await macImpl.requestPermissions(alert: true, badge: true, sound: true);
    }

    _initialized = true;
  }

  Future<void> scheduleTaskReminder({
    required int taskId,
    required String title,
    String? body,
    required DateTime scheduledAt,
    TaskRepeatInterval repeatInterval = TaskRepeatInterval.none,
  }) async {
    await ensureInitialized();

    final scheduleTime = _normalizeSchedule(scheduledAt, repeatInterval);

    final notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        _androidReminderChannel.id,
        _androidReminderChannel.name,
        channelDescription: _androidReminderChannel.description,
        priority: Priority.high,
        importance: Importance.high,
        category: AndroidNotificationCategory.alarm,
        playSound: true,
        sound: _androidAlarmSound,
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        interruptionLevel: InterruptionLevel.critical,
        sound: 'task_alarm.wav',
      ),
      macOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        sound: 'task_alarm.wav',
      ),
    );

    await _notifications.zonedSchedule(
      taskId,
      title,
      body,
      scheduleTime,
      notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: _matchComponents(repeatInterval),
      payload: 'task:$taskId',
    );
  }

  Future<void> cancelTaskReminder(int taskId) async {
    if (!_initialized) {
      return;
    }
    await _notifications.cancel(taskId);
  }

  Future<void> _configureTimezone() async {
    if (_timezoneInitialized) {
      return;
    }

    try {
      tz.initializeTimeZones();
      final currentTimeZone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(currentTimeZone));
      _timezoneInitialized = true;
    } catch (error, stackTrace) {
      log(
        'Failed to configure timezone, falling back to UTC',
        name: 'ReminderScheduler',
        error: error,
        stackTrace: stackTrace,
      );
      tz.initializeTimeZones();
      tz.setLocalLocation(tz.getLocation('UTC'));
      _timezoneInitialized = true;
    }
  }

  tz.TZDateTime _normalizeSchedule(
    DateTime scheduledAt,
    TaskRepeatInterval interval,
  ) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime.from(scheduledAt, tz.local);

    if (!scheduled.isAfter(now)) {
      switch (interval) {
        case TaskRepeatInterval.none:
          scheduled = now.add(const Duration(seconds: 5));
          break;
        case TaskRepeatInterval.daily:
          while (!scheduled.isAfter(now)) {
            scheduled = scheduled.add(const Duration(days: 1));
          }
          break;
        case TaskRepeatInterval.weekly:
          while (!scheduled.isAfter(now)) {
            scheduled = scheduled.add(const Duration(days: 7));
          }
          break;
        case TaskRepeatInterval.monthly:
          while (!scheduled.isAfter(now)) {
            scheduled = tz.TZDateTime(
              tz.local,
              scheduled.year,
              scheduled.month + 1,
              scheduled.day,
              scheduled.hour,
              scheduled.minute,
            );
          }
          break;
      }
    }

    return scheduled;
  }

  DateTimeComponents? _matchComponents(TaskRepeatInterval interval) {
    switch (interval) {
      case TaskRepeatInterval.none:
        return null;
      case TaskRepeatInterval.daily:
        return DateTimeComponents.time;
      case TaskRepeatInterval.weekly:
        return DateTimeComponents.dayOfWeekAndTime;
      case TaskRepeatInterval.monthly:
        return DateTimeComponents.dayOfMonthAndTime;
    }
  }
}
