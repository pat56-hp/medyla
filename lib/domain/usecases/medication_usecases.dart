// MEDYLA - Use Cases Médicament
// Logique métier CRUD médicament - pure Dart, testable

import '../entities/medication.dart';
import '../repositories/medication_repository.dart';

/// Use case: Créer un nouveau médicament
class CreateMedicationUseCase {
  CreateMedicationUseCase(this._repository);
  final MedicationRepository _repository;

  Future<Medication> call({
    required String name,
    required String dci,
    required String dosage,
    required MedicationForm form,
    AdministrationRoute route = AdministrationRoute.oral,
    String? cipCode,
    String? atcCode,
    String? manufacturer,
    bool isPrescriptionOnly = false,
  }) async {
    // Validation
    if (name.trim().isEmpty) {
      throw ArgumentError('Le nom du médicament est requis');
    }
    if (dci.trim().isEmpty) {
      throw ArgumentError('La DCI est requise');
    }
    if (dosage.trim().isEmpty) {
      throw ArgumentError('Le dosage est requis');
    }

    // Vérifier doublon CIP si fourni
    if (cipCode != null && cipCode.isNotEmpty) {
      final existing = await _repository.findByCipCode(cipCode);
      if (existing != null) {
        throw StateError(
          'Un médicament avec ce code CIP existe déjà: ${existing.name}',
        );
      }
    }

    final now = DateTime.now();
    final medication = Medication(
      id: _generateId(),
      name: name.trim(),
      dci: dci.trim(),
      dosage: dosage.trim(),
      form: form,
      route: route,
      cipCode: cipCode?.trim(),
      atcCode: atcCode?.trim(),
      manufacturer: manufacturer?.trim(),
      isPrescriptionOnly: isPrescriptionOnly,
      createdAt: now,
      updatedAt: now,
    );

    return _repository.create(medication);
  }

  String _generateId() =>
      DateTime.now().microsecondsSinceEpoch.toRadixString(36) +
      (DateTime.now().microsecondsSinceEpoch % 1000).toRadixString(36);
}

/// Use case: Obtenir un médicament par ID
class GetMedicationUseCase {
  GetMedicationUseCase(this._repository);
  final MedicationRepository _repository;

  Future<Medication?> call(String id) => _repository.findById(id);
}

/// Use case: Rechercher médicaments
class SearchMedicationsUseCase {
  SearchMedicationsUseCase(this._repository);
  final MedicationRepository _repository;

  Future<List<Medication>> call({
    String? query,
    MedicationForm? form,
    AdministrationRoute? route,
    bool? isPrescriptionOnly,
    int limit = 50,
    int offset = 0,
  }) => _repository.search(
    query: query,
    form: form,
    route: route,
    isPrescriptionOnly: isPrescriptionOnly,
    limit: limit,
    offset: offset,
  );
}

/// Use case: Lister tous les médicaments
class ListMedicationsUseCase {
  ListMedicationsUseCase(this._repository);
  final MedicationRepository _repository;

  Future<List<Medication>> call({int limit = 100, int offset = 0}) =>
      _repository.list(limit: limit, offset: offset);
}

/// Use case: Mettre à jour un médicament
class UpdateMedicationUseCase {
  UpdateMedicationUseCase(this._repository);
  final MedicationRepository _repository;

  Future<Medication> call(Medication medication) async {
    if (medication.name.trim().isEmpty) {
      throw ArgumentError('Le nom du médicament est requis');
    }
    if (medication.dci.trim().isEmpty) {
      throw ArgumentError('La DCI est requise');
    }
    if (medication.dosage.trim().isEmpty) {
      throw ArgumentError('Le dosage est requis');
    }

    // Vérifier doublon CIP (sauf pour lui-même)
    if (medication.cipCode != null && medication.cipCode!.isNotEmpty) {
      final existing = await _repository.findByCipCode(medication.cipCode!);
      if (existing != null && existing.id != medication.id) {
        throw StateError(
          'Un autre médicament utilise ce code CIP: ${existing.name}',
        );
      }
    }

    final updated = medication.copyWith(
      name: medication.name.trim(),
      dci: medication.dci.trim(),
      dosage: medication.dosage.trim(),
      cipCode: medication.cipCode?.trim(),
      atcCode: medication.atcCode?.trim(),
      manufacturer: medication.manufacturer?.trim(),
      updatedAt: DateTime.now(),
    );

    return _repository.update(updated);
  }
}

/// Use case: Supprimer un médicament
class DeleteMedicationUseCase {
  DeleteMedicationUseCase(this._repository);
  final MedicationRepository _repository;

  Future<void> call(String id) => _repository.delete(id);
}

/// Use case: Rechercher par code CIP (scan code-barres)
class FindByCipCodeUseCase {
  FindByCipCodeUseCase(this._repository);
  final MedicationRepository _repository;

  Future<Medication?> call(String cipCode) {
    if (cipCode.trim().isEmpty) return Future.value(null);
    return _repository.findByCipCode(cipCode.trim());
  }
}

/// Use case: Obtenir médicaments par DCI (groupement génériques)
class GetMedicationsByDciUseCase {
  GetMedicationsByDciUseCase(this._repository);
  final MedicationRepository _repository;

  Future<List<Medication>> call(String dci) {
    if (dci.trim().isEmpty) return Future.value([]);
    return _repository.findByDci(dci.trim());
  }
}
