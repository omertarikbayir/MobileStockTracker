import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final _notifications = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _notifications.initialize(const InitializationSettings(android: android));
  }

  static Future<void> showLowStockAlert(String productName) async {
    await _notifications.show(
      0,
      'Düşük Stok Uyarısı',
      '$productName stoğu kritik seviyede!',
      const NotificationDetails(
        android: AndroidNotificationDetails('stock_channel', 'Stok Uyarıları'),
      ),
    );
  }
}
