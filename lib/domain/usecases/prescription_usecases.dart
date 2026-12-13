// MEDYLA - Use Cases Prescription
// Logique métier CRUD prescription + snapshot immuable

import '../entities/prescription.dart';
import '../entities/frequency_config.dart';
import '../entities/dose_event.dart';
import '../repositories/medication_repository.dart';
import '../repositories/prescription_repository.dart';
import '../repositories/dose_repository.dart';
import 'calculate_occurrences.dart';
import 'frequency_parsers.dart';

/// Use case: Créer une prescription avec snapshot immuable du médicament
class CreatePrescriptionUseCase {
  CreatePrescriptionUseCase(
    this._prescriptionRepo,
    this._medicationRepo,
    this._doseRepo,
  );

  final PrescriptionRepository _prescriptionRepo;
  final MedicationRepository _medicationRepo;
  final DoseRepository _doseRepo;

  Future<Prescription> call({
    required String profileId,
    required String medicationId,
    required double doseQuantity,
    required String doseUnit,
    required FrequencyConfig frequencyConfig,
    DoseWindow doseWindow = const DoseWindow(),
    required DateTime startDate,
    DateTime? endDate,
    String? instructions,
    PrescriptionPriority priority = PrescriptionPriority.normal,
  }) async {
    // Validation dates
    if (endDate != null && endDate.isBefore(startDate)) {
      throw ArgumentError('La date de fin doit être après la date de début');
    }

    // Validation fréquence
    final validation = validateFrequencyConfig(frequencyConfig);
    if (validation.isFailure) {
      throw ArgumentError(validation.error);
    }

    // Validation dose
    if (doseQuantity <= 0) {
      throw ArgumentError('La quantité de dose doit être > 0');
    }
    if (doseUnit.trim().isEmpty) {
      throw ArgumentError('L\'unité de dose est requise');
    }

    // Récupérer le médicament pour le snapshot
    final medication = await _medicationRepo.findById(medicationId);
    if (medication == null) {
      throw StateError('Médicament introuvable: $medicationId');
    }

    final now = DateTime.now();
    final prescription = Prescription(
      id: _generateId(),
      profileId: profileId,
      medicationId: medication.id,
      // SNAPSHOT IMMUABLE - copie des champs au moment de la création
      medicationName: medication.name,
      medicationDci: medication.dci,
      medicationDosage: medication.dosage,
      medicationForm: medication.form.value,
      medicationRoute: medication.route.value,
      doseQuantity: doseQuantity,
      doseUnit: doseUnit.trim(),
      frequencyConfig: frequencyConfig,
      doseWindow: doseWindow,
      startDate: startDate,
      endDate: endDate,
      instructions: instructions?.trim(),
      priority: priority,
      isActive: true,
      createdAt: now,
      updatedAt: now,
    );

    final created = await _prescriptionRepo.create(prescription);

    // Programmer les occurrences 30 jours glissants
    await _scheduleNext30Days(created);

    return created;
  }

  /// Programme les occurrences pour les 30 prochains jours
  Future<void> _scheduleNext30Days(Prescription prescription) async {
    final now = DateTime.now();
    final windowStart = now.millisecondsSinceEpoch;
    final windowEnd = now.add(const Duration(days: 30)).millisecondsSinceEpoch;

    final occurrences = calculateOccurrences(
      prescription,
      windowStart,
      windowEnd,
    );

    if (occurrences.isEmpty) {
      return;
    }

    final schedules = occurrences.map((occ) {
      final createdAt = DateTime.now().millisecondsSinceEpoch;
      return DoseSchedule(
        id: '${prescription.id}-${occ.scheduledAt}',
        prescriptionId: prescription.id,
        scheduledAt: occ.scheduledAt,
        status: DoseStatus.pending,
        createdAt: createdAt,
        updatedAt: createdAt,
      );
    }).toList();

    await _doseRepo.createSchedulesBatch(schedules);
  }

  String _generateId() =>
      DateTime.now().microsecondsSinceEpoch.toRadixString(36) +
      (DateTime.now().microsecondsSinceEpoch % 1000).toRadixString(36);
}

/// Use case: Obtenir une prescription
class GetPrescriptionUseCase {
  GetPrescriptionUseCase(this._repository);
  final PrescriptionRepository _repository;

  Future<Prescription?> call(String id) => _repository.findById(id);
}

/// Use case: Lister prescriptions d'un profil
class ListPrescriptionsUseCase {
  ListPrescriptionsUseCase(this._repository);
  final PrescriptionRepository _repository;

  Future<List<Prescription>> call({
    required String profileId,
    bool? isActive,
    int limit = 100,
    int offset = 0,
  }) => _repository.findByProfile(
    profileId: profileId,
    isActive: isActive,
    limit: limit,
    offset: offset,
  );
}

/// Use case: Mettre à jour une prescription
/// Note: Le snapshot médicament est IMMUABLE - ne peut pas être modifié ici
/// Pour changer de médicament, créer une nouvelle prescription
class UpdatePrescriptionUseCase {
  UpdatePrescriptionUseCase(
    this._prescriptionRepo,
    this._doseRepo,
  );

  final PrescriptionRepository _prescriptionRepo;
  final DoseRepository _doseRepo;

  Future<Prescription> call(Prescription prescription) async {
    // Validation dates
    if (prescription.endDate != null &&
        prescription.endDate!.isBefore(prescription.startDate)) {
      throw ArgumentError('La date de fin doit être après la date de début');
    }

    // Validation fréquence
    final validation = validateFrequencyConfig(prescription.frequencyConfig);
    if (validation.isFailure) {
      throw ArgumentError(validation.error);
    }

    if (prescription.doseQuantity <= 0) {
      throw ArgumentError('La quantité de dose doit être > 0');
    }

    final updated = prescription.copyWith(updatedAt: DateTime.now());
    final result = await _prescriptionRepo.update(updated);

    // Reprogrammer : supprimer futures occurrences et recalculer 30j
    await _doseRepo.deleteFutureSchedules(prescription.id);
    await _reprogramNext30Days(result);

    return result;
  }

  Future<void> _reprogramNext30Days(Prescription prescription) async {
    final now = DateTime.now();
    final windowStart = now.millisecondsSinceEpoch;
    final windowEnd = now.add(const Duration(days: 30)).millisecondsSinceEpoch;

    final occurrences = calculateOccurrences(
      prescription,
      windowStart,
      windowEnd,
    );

    if (occurrences.isEmpty) return;

    final schedules = occurrences.map((occ) {
      final createdAt = DateTime.now().millisecondsSinceEpoch;
      return DoseSchedule(
        id: '${prescription.id}-${occ.scheduledAt}',
        prescriptionId: prescription.id,
        scheduledAt: occ.scheduledAt,
        status: DoseStatus.pending,
        createdAt: createdAt,
        updatedAt: createdAt,
      );
    }).toList();

    await _doseRepo.createSchedulesBatch(schedules);
  }
}

/// Use case: Désactiver une prescription (soft delete)
class DeactivatePrescriptionUseCase {
  DeactivatePrescriptionUseCase(
    this._prescriptionRepo,
    this._doseRepo,
  );

  final PrescriptionRepository _prescriptionRepo;
  final DoseRepository _doseRepo;

  Future<void> call(String id) async {
    final prescription = await _prescriptionRepo.findById(id);
    if (prescription == null) return;

    await _prescriptionRepo.update(
      prescription.copyWith(isActive: false, updatedAt: DateTime.now()),
    );

    // Supprimer les occurrences futures
    await _doseRepo.deleteFutureSchedules(id);
  }
}

/// Use case: Réactiver une prescription
class ReactivatePrescriptionUseCase {
  ReactivatePrescriptionUseCase(
    this._prescriptionRepo,
    this._doseRepo,
  );

  final PrescriptionRepository _prescriptionRepo;
  final DoseRepository _doseRepo;

  Future<Prescription> call(String id) async {
    final prescription = await _prescriptionRepo.findById(id);
    if (prescription == null) {
      throw StateError('Prescription introuvable: $id');
    }

    final reactivated = await _prescriptionRepo.update(
      prescription.copyWith(isActive: true, updatedAt: DateTime.now()),
    );

    // Reprogrammer 30j
    final now = DateTime.now();
    final windowStart = now.millisecondsSinceEpoch;
    final windowEnd = now.add(const Duration(days: 30)).millisecondsSinceEpoch;

    final occurrences = calculateOccurrences(
      reactivated,
      windowStart,
      windowEnd,
    );
    if (occurrences.isNotEmpty) {
      final schedules = occurrences.map((occ) {
        final createdAt = DateTime.now().millisecondsSinceEpoch;
        return DoseSchedule(
          id: '${reactivated.id}-${occ.scheduledAt}',
          prescriptionId: reactivated.id,
          scheduledAt: occ.scheduledAt,
          status: DoseStatus.pending,
          createdAt: createdAt,
          updatedAt: createdAt,
        );
      }).toList();
      await _doseRepo.createSchedulesBatch(schedules);
    }

    return reactivated;
  }
}
