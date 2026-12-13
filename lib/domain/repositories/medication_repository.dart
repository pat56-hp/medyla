// MEDYLA - Repository Interface Médicament
// Contrat pour la persistance des médicaments

import '../entities/medication.dart';

abstract class MedicationRepository {
  /// Créer un nouveau médicament
  Future<Medication> create(Medication medication);

  /// Trouver par ID
  Future<Medication?> findById(String id);

  /// Trouver par code CIP (unique)
  Future<Medication?> findByCipCode(String cipCode);

  /// Trouver par DCI
  Future<List<Medication>> findByDci(String dci);

  /// Rechercher avec filtres
  Future<List<Medication>> search({
    String? query,
    MedicationForm? form,
    AdministrationRoute? route,
    bool? isPrescriptionOnly,
    int limit = 50,
    int offset = 0,
  });

  /// Lister tous
  Future<List<Medication>> list({int limit = 100, int offset = 0});

  /// Mettre à jour
  Future<Medication> update(Medication medication);

  /// Supprimer
  Future<void> delete(String id);

  /// Stream de tous les médicaments (pour réactivité)
  Stream<List<Medication>> watchAll();

  /// Stream d'un médicament par ID
  Stream<Medication?> watchById(String id);
}
