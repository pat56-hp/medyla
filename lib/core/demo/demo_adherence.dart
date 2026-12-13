/// Adhérence (en démonstration) d'une journée de traitement.
///
/// Sera remplacé par les données réelles issues des `DoseEvent` lorsque le
/// calendrier sera branché sur le domaine.
class DayAdherence {
  const DayAdherence({required this.scheduled, required this.progress});

  /// `false` quand aucun traitement n'est paramétré ce jour-là :
  /// la date doit alors être affichée sans anneau.
  final bool scheduled;

  /// Part des prises effectuées, entre 0 et 1.
  final double progress;

  static const none = DayAdherence(scheduled: false, progress: 0);
}

const List<double> _demoScores = [
  1,
  0.75,
  0.5,
  1,
  0.25,
  0.75,
  1,
  0.5,
  1,
  1,
  0.75,
  0,
  0.5,
  1,
];

/// Renvoie l'adhérence de démonstration pour [date].
///
/// Les jours multiples de 9 n'ont aucun traitement paramétré (pas d'anneau).
DayAdherence demoAdherenceFor(DateTime date, {DateTime? now}) {
  final reference = now ?? DateTime.now();
  final today = DateTime(reference.year, reference.month, reference.day);

  if (date.day % 9 == 0) return DayAdherence.none;
  if (date.isAfter(today)) {
    // Traitement prévu mais rien de pris : anneau vide.
    return const DayAdherence(scheduled: true, progress: 0);
  }

  final score = _demoScores[(date.day - 1) % _demoScores.length];
  return DayAdherence(scheduled: true, progress: score);
}
