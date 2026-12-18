import 'package:medyla/domain/entities/dose_event.dart';

/// Statut d'un traitement à une date donnée.
enum DemoTreatmentState { active, pending, finished }

/// Une prise enregistrée dans l'historique de démonstration.
class DemoDoseRecord {
  const DemoDoseRecord({
    required this.dayOffset,
    required this.time,
    required this.status,
    this.note,
  });

  /// 0 = aujourd'hui, -1 = hier…
  final int dayOffset;
  final String time;
  final DoseStatus status;
  final String? note;
}

/// Traitement de démonstration partagé par la liste et le détail.
///
/// Les dates sont relatives à la date du jour : la démo reste cohérente quel
/// que soit le jour d'ouverture de l'application.
class DemoTreatment {
  const DemoTreatment({
    required this.id,
    required this.name,
    required this.dosage,
    required this.form,
    required this.times,
    required this.stock,
    required this.stockUnits,
    required this.stockTotal,
    required this.active,
    this.startsAt,
    this.endsAt,
    required this.instructions,
    required this.prescriber,
    required this.specialty,
    required this.priority,
    required this.renewalsLeft,
    required this.notes,
    required this.adherence,
    required this.streak,
    this.frequencyLabelOverride,
    this.history = const [],
  });

  final String id;
  final String name;

  /// Dosage seul (« 1 g », « 500 mg »).
  final String dosage;

  /// Forme galénique (« Comprimé », « Gélule »…).
  final String form;
  final List<String> times;
  final double stock;
  final int stockUnits;
  final int stockTotal;
  final bool active;
  final DateTime? startsAt;
  final DateTime? endsAt;
  final String instructions;
  final String prescriber;
  final String specialty;
  final String priority;
  final int renewalsLeft;
  final String notes;

  /// Observance sur 30 jours (0–1).
  final double adherence;

  /// Série de jours sans prise manquée.
  final int streak;
  final List<DemoDoseRecord> history;

  /// Remplace « n prises / jour » quand la posologie est particulière
  /// (« si besoin », par exemple).
  final String? frequencyLabelOverride;

  bool get lowStock => active && stock <= 0.2;

  int get perDay => times.length;

  String get frequencyLabel =>
      frequencyLabelOverride ??
      '$perDay ${perDay > 1 ? 'prises' : 'prise'} / jour';

  /// « 1 g · 7 prises / jour », comme dans la liste.
  String get dosageLabel => '$dosage · $frequencyLabel';

  /// Part du stock restante (0–1).
  double get stockRatio => stockTotal == 0 ? 0 : stockUnits / stockTotal;

  DemoTreatmentState stateAt(DateTime day) {
    if (!active) return DemoTreatmentState.finished;
    final target = DateTime(day.year, day.month, day.day);
    final start = startsAt;
    if (start != null) {
      final startDay = DateTime(start.year, start.month, start.day);
      if (startDay.isAfter(target)) return DemoTreatmentState.pending;
    }
    return DemoTreatmentState.active;
  }

  int get nextMinutes {
    final now = DateTime.now();
    final current = now.hour * 60 + now.minute;
    for (final time in times) {
      final parts = time.split(':');
      final minutes = int.parse(parts[0]) * 60 + int.parse(parts[1]);
      if (minutes >= current) return minutes;
    }
    return int.parse(times.first.split(':')[0]) * 60 + 1440;
  }

  /// Libellé de prise pour [day] : « Prochaine 14:00 », « Prévue 08:00 »…
  ({String prefix, String time})? doseFor(DateTime day) {
    if (!active) return null;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(day.year, day.month, day.day);

    if (stateAt(today) == DemoTreatmentState.pending) return null;

    if (target.isBefore(today)) {
      return (prefix: 'Prise', time: times.last);
    }
    if (target.isAfter(today)) {
      return (prefix: 'Prévue', time: times.first);
    }

    final current = now.hour * 60 + now.minute;
    for (final time in times) {
      final parts = time.split(':');
      final minutes = int.parse(parts[0]) * 60 + int.parse(parts[1]);
      if (minutes >= current) return (prefix: 'Prochaine', time: time);
    }
    return (prefix: 'Demain', time: times.first);
  }
}

/// Catalogue de démonstration (5 traitements, statuts variés).
List<DemoTreatment> demoTreatments() {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  DateTime offset(int days) => today.add(Duration(days: days));

  return [
    DemoTreatment(
      id: 'amoxicilline',
      name: 'Amoxicilline',
      dosage: '1 g',
      form: 'Comprimé',
      times: const [
        '08:00',
        '10:00',
        '12:00',
        '14:00',
        '16:00',
        '18:00',
        '20:00',
      ],
      stock: 0.82,
      stockUnits: 82,
      stockTotal: 100,
      active: true,
      startsAt: offset(-2),
      endsAt: offset(4),
      instructions:
          'À prendre pendant les repas avec un grand verre d\'eau. Respecter '
          'un intervalle de 2 heures entre deux prises.',
      prescriber: 'Dr Claire Lemaire',
      specialty: 'Médecine générale',
      priority: 'Confort',
      renewalsLeft: 2,
      notes:
          'Angine bactérienne. Terminer la totalité des prises même en cas '
          'd\'amélioration des symptômes.',
      adherence: 0.82,
      streak: 4,
      history: [
        DemoDoseRecord(
          dayOffset: 0,
          time: '08:00',
          status: DoseStatus.taken,
        ),
        DemoDoseRecord(
          dayOffset: 0,
          time: '10:00',
          status: DoseStatus.taken,
          note: 'Pendant le petit-déjeuner',
        ),
        DemoDoseRecord(
          dayOffset: -1,
          time: '20:00',
          status: DoseStatus.taken,
        ),
        DemoDoseRecord(
          dayOffset: -1,
          time: '18:00',
          status: DoseStatus.partial,
          note: 'Demi-dose',
        ),
        DemoDoseRecord(
          dayOffset: -2,
          time: '14:00',
          status: DoseStatus.missed,
        ),
        DemoDoseRecord(
          dayOffset: -2,
          time: '12:00',
          status: DoseStatus.taken,
        ),
      ],
    ),
    DemoTreatment(
      id: 'doliprane',
      name: 'Doliprane',
      dosage: '500 mg',
      form: 'Comprimé',
      times: const ['08:00', '14:00', '20:00'],
      stock: 0.41,
      stockUnits: 25,
      stockTotal: 60,
      active: true,
      startsAt: offset(-5),
      endsAt: offset(9),
      instructions:
          'Si douleur ou fièvre, sans dépasser 3 prises par jour. Espacer '
          'les prises d\'au moins 4 heures.',
      prescriber: 'Dr Antoine Mercier',
      specialty: 'Rhumatologie',
      priority: 'Confort',
      renewalsLeft: 1,
      notes: 'Traitement antalgique de fond pendant la phase inflammatoire.',
      adherence: 0.94,
      streak: 12,
      history: [
        DemoDoseRecord(
          dayOffset: 0,
          time: '08:00',
          status: DoseStatus.taken,
        ),
        DemoDoseRecord(
          dayOffset: -1,
          time: '20:00',
          status: DoseStatus.taken,
        ),
        DemoDoseRecord(
          dayOffset: -1,
          time: '14:00',
          status: DoseStatus.taken,
        ),
        DemoDoseRecord(
          dayOffset: -1,
          time: '08:00',
          status: DoseStatus.taken,
        ),
      ],
    ),
    DemoTreatment(
      id: 'ibuprofene',
      name: 'Ibuprofène',
      dosage: '200 mg',
      form: 'Comprimé',
      times: const ['12:00'],
      stock: 0.12,
      stockUnits: 3,
      stockTotal: 24,
      active: true,
      startsAt: offset(-10),
      endsAt: offset(20),
      instructions:
          'À prendre au moment des repas, uniquement en cas de douleur. '
          'Ne pas dépasser 1 prise par jour.',
      prescriber: 'Dr Claire Lemaire',
      specialty: 'Médecine générale',
      priority: 'Critique',
      renewalsLeft: 0,
      notes:
          'Surveiller le stock : une nouvelle boîte est nécessaire sous '
          '3 jours.',
      adherence: 0.67,
      streak: 2,
      frequencyLabelOverride: 'si besoin',
      history: [
        DemoDoseRecord(
          dayOffset: -1,
          time: '12:00',
          status: DoseStatus.skipped,
          note: 'Douleur absente',
        ),
        DemoDoseRecord(
          dayOffset: -2,
          time: '12:00',
          status: DoseStatus.taken,
        ),
        DemoDoseRecord(
          dayOffset: -4,
          time: '12:00',
          status: DoseStatus.missed,
        ),
      ],
    ),
    DemoTreatment(
      id: 'magnesium',
      name: 'Magnésium',
      dosage: '300 mg',
      form: 'Gélule',
      times: const ['09:00'],
      stock: 1,
      stockUnits: 90,
      stockTotal: 90,
      active: true,
      startsAt: offset(2),
      endsAt: offset(32),
      instructions:
          'Une gélule le matin au cours du petit-déjeuner, pendant 30 jours.',
      prescriber: 'Dr Claire Lemaire',
      specialty: 'Médecine générale',
      priority: 'Préventif',
      renewalsLeft: 3,
      notes: 'Cure de magnésium débutant dans 2 jours.',
      adherence: 0,
      streak: 0,
    ),
    DemoTreatment(
      id: 'omeprazole',
      name: 'Oméprazole',
      dosage: '20 mg',
      form: 'Gélule',
      times: const ['07:30'],
      stock: 0,
      stockUnits: 0,
      stockTotal: 30,
      active: false,
      startsAt: offset(-30),
      endsAt: offset(-5),
      instructions:
          'Une gélule le matin à jeun, 30 minutes avant le petit-déjeuner.',
      prescriber: 'Dr Sophie Bernard',
      specialty: 'Gastro-entérologie',
      priority: 'Confort',
      renewalsLeft: 0,
      notes:
          'Traitement terminé. Bilan de contrôle prévu avec le '
          'gastro-entérologue.',
      adherence: 0.88,
      streak: 0,
      history: [
        DemoDoseRecord(
          dayOffset: -6,
          time: '07:30',
          status: DoseStatus.taken,
        ),
        DemoDoseRecord(
          dayOffset: -7,
          time: '07:30',
          status: DoseStatus.taken,
        ),
        DemoDoseRecord(
          dayOffset: -8,
          time: '07:30',
          status: DoseStatus.missed,
        ),
      ],
    ),
  ];
}

/// Retrouve un traitement de démonstration par son identifiant.
DemoTreatment? demoTreatmentById(String id) {
  for (final treatment in demoTreatments()) {
    if (treatment.id == id) return treatment;
  }
  return null;
}
