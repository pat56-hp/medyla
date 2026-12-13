// MEDYLA - Database Drift principal
// Tables définies en Dart pour génération fiable

import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';
import 'package:sqlite3_flutter_libs/sqlite3_flutter_libs.dart';

part 'app_database.g.dart';

// ============================================
// TABLES DRIFT (définies en Dart)
// ============================================

/// Médicaments
class Medications extends Table {
  TextColumn get id => text()(); // UUID
  TextColumn get name => text()();
  TextColumn get dci => text().nullable()();
  TextColumn get dosage => text()();
  TextColumn get form => text()();
  TextColumn get route => text().withDefault(const Constant('oral'))();
  TextColumn get cipCode => text().nullable()();
  TextColumn get atcCode => text().nullable()();
  TextColumn get manufacturer => text().nullable()();
  BoolColumn get isPrescriptionOnly =>
      boolean().withDefault(const Constant(false))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Prescriptions / Ordonnances
class Prescriptions extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().withDefault(const Constant('self'))();
  // Snapshot immuable du médicament
  TextColumn get medicationId => text()();
  TextColumn get medicationName => text()();
  TextColumn get medicationDci => text().nullable()();
  TextColumn get medicationDosage => text()();
  TextColumn get medicationForm => text()();
  TextColumn get medicationRoute =>
      text().withDefault(const Constant('oral'))();
  // Posologie
  RealColumn get doseQuantity => real()();
  TextColumn get doseUnit => text()();
  // Fréquence (JSON)
  TextColumn get frequencyType =>
      text()(); // fixed_hours, interval, windows, specific_days, cycle, prn
  TextColumn get frequencyConfig => text()(); // JSON selon type
  // Fenêtre de prise
  IntColumn get windowBeforeMinutes =>
      integer().withDefault(const Constant(30))();
  IntColumn get windowAfterMinutes =>
      integer().withDefault(const Constant(60))();
  // Dates
  IntColumn get startDate => integer()();
  IntColumn get endDate => integer().nullable()();
  // Instructions
  TextColumn get instructions => text().nullable()();
  IntColumn get priority => integer().withDefault(
    const Constant(1),
  )(); // 1=normal, 2=important, 3=critique
  // Métadonnées
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Occurrences programmées de prise
class DoseSchedules extends Table {
  TextColumn get id => text()();
  TextColumn get prescriptionId => text()();
  IntColumn get scheduledAt => integer()();
  // Statut
  TextColumn get status => text().withDefault(
    const Constant('pending'),
  )(); // pending, taken, missed, skipped, snoozed, partial
  // Quantité réelle (pour partial)
  RealColumn get actualQuantity => real().nullable()();
  TextColumn get actualUnit => text().nullable()();
  // Métadonnées prise
  IntColumn get takenAt => integer().nullable()();
  TextColumn get source =>
      text().nullable()(); // notification, manual, imported
  TextColumn get note => text().nullable()();
  IntColumn get effectRating => integer().nullable()(); // 1-5
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  // Notifications programmées (JSON array)
  TextColumn get notificationIds => text().nullable()();
  // Récurrence
  BoolColumn get isRecurringInstance =>
      boolean().withDefault(const Constant(false))();
  TextColumn get recurrenceRule => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Historique immuable des prises
class DoseLogs extends Table {
  TextColumn get id => text()();
  TextColumn get doseScheduleId => text()();
  TextColumn get prescriptionId => text()();
  TextColumn get profileId => text().withDefault(const Constant('self'))();
  // Données de la prise
  TextColumn get status => text()(); // taken, skipped, partial
  IntColumn get scheduledAt => integer()();
  IntColumn get takenAt => integer()();
  RealColumn get doseQuantity => real()();
  TextColumn get doseUnit => text()();
  RealColumn get actualQuantity => real().nullable()();
  TextColumn get actualUnit => text().nullable()();
  TextColumn get note => text().nullable()();
  IntColumn get effectRating => integer().nullable()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get source => text()(); // notification, manual, imported
  IntColumn get createdAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Profils utilisateurs
class Profiles extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get birthDate => integer().nullable()();
  RealColumn get weightKg => real().nullable()();
  RealColumn get heightCm => real().nullable()();
  TextColumn get gender =>
      text().nullable()(); // male, female, other, prefer_not_to_say
  // Préférences
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  TextColumn get languageCode => text().withDefault(const Constant('fr'))();
  TextColumn get timezoneIana => text().nullable()();
  // Consentement RGPD
  IntColumn get consentGivenAt => integer().nullable()();
  TextColumn get consentVersionHash => text().nullable()();
  // Métadonnées
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Paramètres globaux
class Settings extends Table {
  TextColumn get settingKey => text()();
  TextColumn get value => text()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {settingKey};
}

// ============================================
// DATABASE CLASS
// ============================================

@DriftDatabase(
  tables: [
    Medications,
    Prescriptions,
    DoseSchedules,
    DoseLogs,
    Profiles,
    Settings,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase._() : super(_openConnection());

  static AppDatabase? _instance;
  static AppDatabase get instance => _instance ??= AppDatabase._();

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      await _createDefaultProfile();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // Migrations futures
    },
  );

  Future<void> _createDefaultProfile() async {
    final now = DateTime.now().millisecondsSinceEpoch;
    await into(profiles).insert(
      ProfilesCompanion.insert(
        id: 'self',
        name: 'Moi',
        themeMode: const Value('system'),
        languageCode: const Value('fr'),
        isActive: const Value(true),
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  @override
  Future<void> close() async {
    await super.close();
    _instance = null;
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'medyla.db'));

    // Apply workaround for old Android versions
    await applyWorkaroundToOpenSqlite3OnOldAndroidVersions();

    return NativeDatabase.createInBackground(
      file,
      sqlite3: () => sqlite3,
    );
  });
}
