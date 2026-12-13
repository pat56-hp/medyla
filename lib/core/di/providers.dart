// MEDYLA - Providers globaux Riverpod
// Providers simples sans @riverpod (le générateur a besoin des classes Drift générées)

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:medyla/data/database/app_database.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:workmanager/workmanager.dart';

/// Base de données Drift - Provider simple (singleton)
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase.instance;
});

/// Stockage sécurisé
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );
});

/// Service de notifications locales
final notificationServiceProvider = Provider<FlutterLocalNotificationsPlugin>((
  ref,
) {
  return FlutterLocalNotificationsPlugin();
});

/// Provider pour workmanager
final workmanagerProvider = Provider<Workmanager>((ref) {
  return Workmanager();
});
