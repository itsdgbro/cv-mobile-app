import 'package:permission_handler/permission_handler.dart';

class DevicePermissionService {
  DevicePermissionService._();

  static Future<PermissionStatus> requestMicrophone() =>
      Permission.microphone.request();

  static Future<PermissionStatus> requestNotifications() =>
      Permission.notification.request();

  static Future<bool> openSettings() => openAppSettings();
}
