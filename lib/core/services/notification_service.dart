import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Service de notifications locales.
///
/// En U8, il ne fait que demander l'autorisation système ; la planification
/// des rappels viendra avec la persistance des traitements.
class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  static const _darwinSettings = DarwinInitializationSettings(
    requestAlertPermission: false,
    requestSoundPermission: false,
    requestBadgePermission: false,
  );

  static const _settings = InitializationSettings(
    iOS: _darwinSettings,
    macOS: _darwinSettings,
  );

  /// Initialise le plugin sans déclencher de demande d'autorisation.
  Future<void> initialize() async {
    if (_initialized) return;
    await _plugin.initialize(settings: _settings);
    _initialized = true;
  }

  /// Demande l'autorisation d'afficher des notifications.
  ///
  /// Retourne `false` si elle est refusée, indisponible ou en cas d'erreur.
  Future<bool> requestPermission() async {
    try {
      await initialize();
      final ios = _plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
      if (ios != null) {
        final granted = await ios.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        return granted ?? false;
      }
      final android = _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
      if (android != null) {
        final granted = await android.requestNotificationsPermission();
        return granted ?? false;
      }
      final macos = _plugin
          .resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin
          >();
      if (macos != null) {
        final granted = await macos.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        return granted ?? false;
      }
      return false;
    } on Object catch (_) {
      return false;
    }
  }
}
