import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/demo/demo_adherence.dart';
import 'package:medyla/presentation/widgets/common/adherence_ring.dart';

/// Ligne de jours (semaine courante) commune à l'accueil et aux traitements.
///
/// Chaque jour affiche un anneau de progression (part de prises effectuées).
/// Un jour sans traitement paramétré n'a pas d'anneau. Le chevron ouvre le
/// calendrier plein écran.
class DayStrip extends StatelessWidget {
  const DayStrip({
    required this.selectedDay,
    required this.onDayTap,
    required this.onExpandTap,
    super.key,
  });

  final DateTime selectedDay;
  final ValueChanged<DateTime> onDayTap;
  final VoidCallback onExpandTap;

  static const _labels = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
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

  @override
  Widget build(BuildContext context) {
    final monday = selectedDay.subtract(
      Duration(days: selectedDay.weekday - 1),
    );
    final days = List.generate(
      7,
      (i) => DateTime(monday.year, monday.month, monday.day + i),
    );
    final today = _todayDate();

    return Column(
      children: [
        Row(
          children: [
            Text(
              _monthNames[selectedDay.month - 1],
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: kSageMuted,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: onExpandTap,
              behavior: HitTestBehavior.opaque,
              child: const Icon(
                LucideIcons.chevronDown,
                size: 16,
                color: kSageMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(days.length, (i) {
            final day = days[i];
            final isSelected = _sameDay(day, selectedDay);

            return GestureDetector(
              onTap: () => onDayTap(day),
              behavior: HitTestBehavior.opaque,
              child: Column(
                children: [
                  Text(
                    _labels[i],
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: kSageMuted,
                    ),
                  ),
                  const SizedBox(height: 7),
                  _DayStripRing(
                    day: day,
                    adherence: demoAdherenceFor(day),
                    isSelected: isSelected,
                    isToday: _sameDay(day, today),
                    isFuture: day.isAfter(today),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }

  DateTime _todayDate() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

/// Anneau d'un jour de la ligne : même lecture que le calendrier.
class _DayStripRing extends StatelessWidget {
  const _DayStripRing({
    required this.day,
    required this.adherence,
    required this.isSelected,
    required this.isToday,
    required this.isFuture,
  });

  final DateTime day;
  final DayAdherence adherence;
  final bool isSelected;
  final bool isToday;
  final bool isFuture;

  static const double _size = 38;

  Color get _ringColor {
    if (isSelected) return kSurface;
    if (adherence.progress <= 0) return kDoseMissed;
    if (adherence.progress >= 0.5) return kSagePrimary;
    return kAmber;
  }

  Color get _trackColor {
    if (isSelected) return kSurface.withValues(alpha: 0.35);
    if (isFuture) return kDosePending.withValues(alpha: 0.30);
    if (adherence.progress <= 0) return kDoseMissed.withValues(alpha: 0.20);
    return kSagePrimary.withValues(alpha: 0.18);
  }

  Color get _textColor {
    if (isSelected) return kSurface;
    if (!adherence.scheduled) return kSageMuted;
    if (isFuture) return kTextSecondary;
    if (adherence.progress <= 0) return kDoseMissed;
    return isToday ? kForest : kInk;
  }

  @override
  Widget build(BuildContext context) {
    final label = Text(
      '${day.day}',
      style: TextStyle(
        fontSize: 14,
        fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
        color: _textColor,
      ),
    );

    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      width: _size,
      height: _size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected
            ? kSagePrimary
            : isToday
            ? kMintSurface
            : Colors.transparent,
      ),
      child: adherence.scheduled
          ? AdherenceRing(
              progress: isFuture ? 0 : adherence.progress,
              color: _ringColor,
              trackColor: _trackColor,
              size: _size,
              strokeWidth: 2.6,
              child: Center(child: label),
            )
          : Center(child: label),
    );
  }
}
