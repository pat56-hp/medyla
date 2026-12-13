import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/demo/demo_adherence.dart';
import 'package:medyla/core/theme/app_theme.dart';
import 'package:medyla/presentation/widgets/common/adherence_ring.dart';

/// Calendrier plein écran (hors bottom bar), ouvert depuis l'accueil.
///
/// Chaque jour traité affiche un anneau de progression représentant la part
/// de prises effectuées. Un jour sans traitement paramétré n'a pas d'anneau.
/// Sélectionner un jour renvoie la date à l'accueil.
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  static const _monthNames = [
    'Janvier',
    'Février',
    'Mars',
    'Avril',
    'Mai',
    'Juin',
    'Juillet',
    'Août',
    'Septembre',
    'Octobre',
    'Novembre',
    'Décembre',
  ];
  static const _weekdayLabels = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  late DateTime _visibleMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _visibleMonth = DateTime(now.year, now.month);
  }

  void _previousMonth() {
    setState(() {
      _visibleMonth = DateTime(_visibleMonth.year, _visibleMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _visibleMonth = DateTime(_visibleMonth.year, _visibleMonth.month + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.chevronLeft),
          tooltip: 'Retour',
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text('Calendrier'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: _previousMonth,
                  icon: const Icon(LucideIcons.chevronLeft),
                  tooltip: 'Mois précédent',
                ),
                Expanded(
                  child: Text(
                    '${_monthNames[_visibleMonth.month - 1]} ${_visibleMonth.year}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _nextMonth,
                  icon: const Icon(LucideIcons.chevronRight),
                  tooltip: 'Mois suivant',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: _weekdayLabels
                  .map(
                    (label) => Expanded(
                      child: Text(
                        label,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: kSageMuted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Expanded(
                    child: _MonthGrid(
                      month: _visibleMonth,
                      onDayTap: (day) => Navigator.of(context).pop(day),
                    ),
                  ),
                  const _AdherenceLegend(),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final now = DateTime.now();
                  Navigator.of(context).pop(
                    DateTime(now.year, now.month, now.day),
                  );
                },
                child: const Text('Aujourd\'hui'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({required this.month, required this.onDayTap});

  final DateTime month;
  final ValueChanged<DateTime> onDayTap;

  @override
  Widget build(BuildContext context) {
    final firstDay = DateTime(month.year, month.month, 1);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final leadingEmpty = firstDay.weekday - 1; // lundi = 0
    final totalCells = leadingEmpty + daysInMonth;

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return GridView.builder(
      padding: const EdgeInsets.only(top: 4),
      itemCount: totalCells,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        childAspectRatio: 0.92,
      ),
      itemBuilder: (context, index) {
        if (index < leadingEmpty) return const SizedBox.shrink();

        final dayNumber = index - leadingEmpty + 1;
        final date = DateTime(month.year, month.month, dayNumber);

        return _DayCell(
          date: date,
          isToday: _sameDay(date, today),
          isFuture: date.isAfter(today),
          adherence: demoAdherenceFor(date),
          onTap: () => onDayTap(date),
        );
      },
    );
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

/// Cellule d'un jour : date centrée dans un anneau de progression
/// (ou sans anneau si aucune prise n'est paramétrée).
class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.date,
    required this.isToday,
    required this.isFuture,
    required this.adherence,
    required this.onTap,
  });

  final DateTime date;
  final bool isToday;
  final bool isFuture;
  final DayAdherence adherence;
  final VoidCallback onTap;

  static const double _ringSize = 38;
  static const double _strokeWidth = 3;

  Color get _ringColor {
    if (adherence.progress <= 0) return kDoseMissed;
    if (adherence.progress >= 0.5) return kSagePrimary;
    return kAmber;
  }

  Color get _trackColor {
    if (isFuture) return kDosePending.withValues(alpha: 0.30);
    if (adherence.progress <= 0) return kDoseMissed.withValues(alpha: 0.20);
    return kSagePrimary.withValues(alpha: 0.16);
  }

  Color get _textColor {
    if (!adherence.scheduled) return kSageMuted;
    if (isFuture) return kTextSecondary;
    if (adherence.progress <= 0) return kDoseMissed;
    return isToday ? kForest : kInk;
  }

  @override
  Widget build(BuildContext context) {
    final label = Text(
      '${date.day}',
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: isToday ? FontWeight.w800 : FontWeight.w600,
        color: _textColor,
      ),
    );

    Widget cell = Center(child: label);

    if (adherence.scheduled) {
      cell = AdherenceRing(
        progress: isFuture ? 0 : adherence.progress,
        color: _ringColor,
        trackColor: _trackColor,
        size: _ringSize,
        strokeWidth: _strokeWidth,
        child: Center(child: label),
      );

      if (isToday) {
        cell = Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: kMintSurface,
          ),
          child: cell,
        );
      }
    }

    return InkWell(
      borderRadius: BorderRadius.circular(kRadiusXLarge),
      onTap: onTap,
      child: Center(child: cell),
    );
  }
}

/// Rappel discret de la signification des anneaux.
class _AdherenceLegend extends StatelessWidget {
  const _AdherenceLegend();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 16,
        runSpacing: 6,
        children: [
          _LegendMark(progress: 1, color: kSagePrimary, label: 'Complet'),
          _LegendMark(progress: 0.5, color: kSagePrimary, label: 'Partiel'),
          _LegendMark(progress: 0, color: kDoseMissed, label: 'Manqué'),
          _LegendMark(
            progress: 0,
            color: kSageMuted,
            label: 'Aucune prise',
            showRing: false,
          ),
        ],
      ),
    );
  }
}

class _LegendMark extends StatelessWidget {
  const _LegendMark({
    required this.progress,
    required this.color,
    required this.label,
    this.showRing = true,
  });

  final double progress;
  final Color color;
  final String label;
  final bool showRing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showRing)
          AdherenceRing(
            progress: progress,
            color: color,
            trackColor: color.withValues(alpha: 0.2),
            size: 12,
            strokeWidth: 1.8,
          )
        else
          const SizedBox(width: 12, height: 12),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 9.5,
            fontWeight: FontWeight.w600,
            color: kSageMuted,
          ),
        ),
      ],
    );
  }
}
