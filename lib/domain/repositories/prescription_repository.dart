// MEDYLA - Repository Interface Prescription
// Contrat pour la persistance des prescriptions

import '../entities/prescription.dart';

abstract class PrescriptionRepository {
  /// Créer une nouvelle prescription
  Future<Prescription> create(Prescription prescription);

  /// Trouver par ID
  Future<Prescription?> findById(String id);

  /// Lister prescriptions d'un profil
  Future<List<Prescription>> findByProfile({
    required String profileId,
    bool? isActive,
    int limit = 100,
    int offset = 0,
  });

  /// Lister prescriptions pour un médicament
  Future<List<Prescription>> findByMedication(String medicationId);

  /// Mettre à jour
  Future<Prescription> update(Prescription prescription);

  /// Supprimer (soft delete = isActive = false)
  Future<void> delete(String id);

  /// Supprimer définitivement
  Future<void> hardDelete(String id);

  /// Stream prescriptions actives d'un profil
  Stream<List<Prescription>> watchActiveByProfile(String profileId);

  /// Stream d'une prescription
  Stream<Prescription?> watchById(String id);

  /// Compter prescriptions actives
  Future<int> countActiveByProfile(String profileId);
}
