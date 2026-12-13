import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/demo/demo_adherence.dart';
import 'package:medyla/core/theme/app_theme.dart';
import 'package:medyla/domain/entities/dose_event.dart';
import 'package:medyla/presentation/widgets/common/adherence_ring.dart';
import 'package:medyla/presentation/widgets/common/app_card.dart';
import 'package:medyla/presentation/widgets/common/circle_icon_button.dart';
import 'package:medyla/presentation/widgets/common/progress_ring.dart';
import 'package:medyla/presentation/widgets/common/section_header.dart';
import 'package:medyla/presentation/widgets/common/status_badge.dart';

/// Écran d'accueil (U3.1) — refonte visuelle « wellness doux & clinique ».
///
/// Ligne de jours (ouverture du calendrier en grand), carte hero mint,
/// 3 statistiques teintées, carousel et timeline des prises du jour.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DateTime _today = DateTime.now();
  late DateTime _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime(_today.year, _today.month, _today.day);
  }

  Future<void> _openCalendar() async {
    final picked = await context.push<DateTime>('/calendar');
    if (picked != null && mounted) {
      setState(() => _selectedDay = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 104),
        children: [
          _Header(onCalendarTap: _openCalendar),
          const SizedBox(height: 22),
          _WeekStrip(
            selectedDay: _selectedDay,
            onDayTap: (day) => setState(() => _selectedDay = day),
            onExpandTap: _openCalendar,
          ),
          const SizedBox(height: 22),
          const _HeroCard(),
          const SizedBox(height: 14),
          const _StatsRow(),
          const SizedBox(height: 14),
          const _PageDots(),
          const SizedBox(height: 26),
          SectionHeader(
            title: 'Récemment ajoutés',
            trailingLabel: 'Tout voir',
            onTrailingTap: () => context.go('/treatments'),
          ),
          const SizedBox(height: 12),
          const _RecentCarousel(),
          const SizedBox(height: 26),
          SectionHeader(
            title: 'Traitements du jour',
            onTrailingTap: () => context.go('/treatments'),
          ),
          const SizedBox(height: 14),
          const _TodayDoses(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// En-tête
// ─────────────────────────────────────────────────────────────
class _Header extends StatelessWidget {
  const _Header({required this.onCalendarTap});

  final VoidCallback onCalendarTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bonjour',
              style: theme.textTheme.bodySmall?.copyWith(
                color: kSageMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'Medyla',
              style: theme.textTheme.headlineLarge?.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.8,
                color: kInk,
              ),
            ),
          ],
        ),
        const Spacer(),
        CircleIconButton(
          icon: LucideIcons.calendarDays,
          onPressed: onCalendarTap,
          tooltip: 'Ouvrir le calendrier',
        ),
        const SizedBox(width: 8),
        const _StreakPill(),
      ],
    );
  }
}

class _StreakPill extends StatelessWidget {
  const _StreakPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: kAmberSoft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.flame, size: 16, color: kPeach),
          const SizedBox(width: 4),
          Text(
            '1',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: kForest,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Ligne de jours
// ─────────────────────────────────────────────────────────────
class _WeekStrip extends StatelessWidget {
  const _WeekStrip({
    required this.selectedDay,
    required this.onDayTap,
    required this.onExpandTap,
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
                  _HomeDayRing(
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

/// Anneau de la ligne de jours de l'accueil : même lecture que le calendrier
/// (part de prises effectuées), sans anneau si aucune prise n'est paramétrée.
class _HomeDayRing extends StatelessWidget {
  const _HomeDayRing({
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

// ─────────────────────────────────────────────────────────────
// Carte hero
// ─────────────────────────────────────────────────────────────
class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(kRadiusXLarge),
        gradient: const LinearGradient(
          colors: [kMintSurface, Color(0xFFF7FBF7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: kForest.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Prochaine prise · 14:00',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: kForest,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const _Pill(text: 'dans 2 h', background: kSkySoft, color: kSky),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Doliprane',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: kInk,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '500 mg · 1 comprimé',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: kSageMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const ProgressRing(
                value: 0.75,
                size: 84,
                strokeWidth: 10,
                color: kSagePrimary,
                trackColor: kSurface,
                child: Icon(
                  LucideIcons.pill,
                  size: 26,
                  color: kForest,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 0.75,
                    minHeight: 6,
                    backgroundColor: kSurface.withValues(alpha: 0.7),
                    color: kSagePrimary,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                '3/4 prises',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: kForest,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.text,
    required this.background,
    required this.color,
  });

  final String text;
  final Color background;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// 3 statistiques
// ─────────────────────────────────────────────────────────────
class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return const IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _StatCard(
              value: '14:00',
              label: 'Prochaine',
              accent: kSky,
              background: kSkySoft,
              icon: LucideIcons.clock,
              child: ProgressRing(
                value: 0.35,
                size: 44,
                strokeWidth: 6,
                color: kSky,
                trackColor: kSurface,
                child: Icon(LucideIcons.clock, size: 14, color: kSky),
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: _StatCard(
              value: '2h',
              label: 'Dernière prise',
              accent: kLavender,
              background: kLavenderSoft,
              icon: LucideIcons.activity,
              child: _BodyDot(color: kLavender),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: _StatCard(
              value: '41%',
              label: 'Stock',
              accent: kPeach,
              background: kPeachSoft,
              icon: LucideIcons.pill,
              child: ProgressRing(
                value: 0.41,
                size: 44,
                strokeWidth: 6,
                color: kPeach,
                trackColor: kSurface,
                child: Icon(LucideIcons.pill, size: 13, color: kPeach),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.value,
    required this.label,
    required this.accent,
    required this.background,
    required this.icon,
    required this.child,
  });

  final String value;
  final String label;
  final Color accent;
  final Color background;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(kRadiusLarge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  value,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: kInk,
                  ),
                ),
              ),
              Icon(icon, size: 15, color: accent),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 2,
            style: theme.textTheme.labelSmall?.copyWith(
              color: kSageMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Center(child: child),
        ],
      ),
    );
  }
}

class _BodyDot extends StatelessWidget {
  const _BodyDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(
            LucideIcons.accessibility,
            size: 40,
            color: kDosePending,
          ),
          Positioned(
            bottom: 6,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ),
        ],
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        return Container(
          width: 6,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: i == 0 ? kInk : kDosePending,
          ),
        );
      }),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Carousel « Récemment ajoutés »
// ─────────────────────────────────────────────────────────────
/// Donnée d'affichage d'un médicament récemment ajouté (démo).
class _RecentMedication {
  const _RecentMedication({
    required this.name,
    required this.dosage,
    required this.schedule,
    required this.stockLabel,
    required this.stock,
    required this.accent,
    required this.deepAccent,
    required this.tint,
  });

  final String name;
  final String dosage;
  final String schedule;
  final String stockLabel;
  final double stock;
  final Color accent;
  final Color deepAccent;
  final Color tint;
}

class _RecentCarousel extends StatelessWidget {
  const _RecentCarousel();

  static const List<_RecentMedication> _items = [
    _RecentMedication(
      name: 'Doliprane',
      dosage: '500 mg · 1 comprimé',
      schedule: 'Matin',
      stockLabel: 'Stock 41 %',
      stock: 0.41,
      accent: kSagePrimary,
      deepAccent: kForest,
      tint: kMintSurface,
    ),
    _RecentMedication(
      name: 'Ibuprofène',
      dosage: '200 mg · 1 comprimé',
      schedule: 'Si besoin',
      stockLabel: 'Stock 68 %',
      stock: 0.68,
      accent: kLavender,
      deepAccent: Color(0xFF6B5BB0),
      tint: kLavenderSoft,
    ),
    _RecentMedication(
      name: 'Amoxicilline',
      dosage: '1 g · 1 gélule',
      schedule: '3× / jour',
      stockLabel: 'Stock 82 %',
      stock: 0.82,
      accent: kSky,
      deepAccent: Color(0xFF3F6F95),
      tint: kSkySoft,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 184,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: _items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => _RecentMedCard(item: _items[i]),
      ),
    );
  }
}

/// Carte « poster » : visuel teinté en haut (icône + fréquence) et
/// informations lisibles en bas (nom, dosage, stock).
class _RecentMedCard extends StatelessWidget {
  const _RecentMedCard({required this.item});

  final _RecentMedication item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 172,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kRadiusXLarge),
          border: Border.all(color: kSurface, width: 1.2),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [item.tint, kSurface],
            stops: const [0, 0.68],
          ),
          boxShadow: [
            BoxShadow(
              color: item.accent.withValues(alpha: 0.18),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(kRadiusXLarge - 1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 84, child: _MedicationVisual(item: item)),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                        color: kInk,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.dosage,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: kSageMuted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: item.stock,
                        minHeight: 4,
                        backgroundColor: item.tint,
                        color: item.accent,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.stockLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: kSageMuted,
                            ),
                          ),
                        ),
                        const Icon(
                          LucideIcons.chevronRight,
                          size: 14,
                          color: kSageMuted,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Partie haute de la carte : halos colorés, pastille d'icône et badge
/// de fréquence.
class _MedicationVisual extends StatelessWidget {
  const _MedicationVisual({required this.item});

  final _RecentMedication item;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -36,
          right: -28,
          child: _Halo(size: 104, color: item.accent.withValues(alpha: 0.16)),
        ),
        Positioned(
          bottom: -8,
          right: 40,
          child: _Halo(size: 40, color: item.accent.withValues(alpha: 0.12)),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: kSurface,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: item.accent.withValues(alpha: 0.28),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(LucideIcons.pill, size: 22, color: item.accent),
          ),
        ),
        Positioned(
          top: 16,
          right: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: kSurface.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              item.schedule,
              style: TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
                color: item.deepAccent,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Halo extends StatelessWidget {
  const _Halo({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Timeline des prises du jour
// ─────────────────────────────────────────────────────────────
class _TodayDoses extends StatelessWidget {
  const _TodayDoses();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _DoseTimelineTile(
          time: '08:00',
          name: 'Doliprane',
          dosage: '1 comprimé · 500 mg',
          status: DoseStatus.taken,
          isLast: false,
        ),
        _DoseTimelineTile(
          time: '12:00',
          name: 'Amoxicilline',
          dosage: '1 gélule · 1 g',
          status: DoseStatus.pending,
          isLast: true,
        ),
      ],
    );
  }
}

class _DoseTimelineTile extends StatelessWidget {
  const _DoseTimelineTile({
    required this.time,
    required this.name,
    required this.dosage,
    required this.status,
    required this.isLast,
  });

  final String time;
  final String name;
  final String dosage;
  final DoseStatus status;
  final bool isLast;

  Color get _dotColor {
    return switch (status) {
      DoseStatus.taken => kSagePrimary,
      DoseStatus.missed => kDoseMissed,
      DoseStatus.partial => kAmber,
      DoseStatus.skipped => kDoseSkipped,
      DoseStatus.snoozed => kSky,
      DoseStatus.pending => kDosePending,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 44,
            child: Padding(
              padding: const EdgeInsets.only(top: 18),
              child: Text(
                time,
                textAlign: TextAlign.right,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: kInk,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Column(
            children: [
              Container(
                width: 2,
                height: 14,
                color: kSagePrimary.withValues(alpha: 0.35),
              ),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: Container(
                  width: 2,
                  color: isLast
                      ? Colors.transparent
                      : kSagePrimary.withValues(alpha: 0.35),
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppCard(
                padding: const EdgeInsets.all(12),
                shadow: const [],
                //border: Border.all(color: kMintSurface, width: 1.2),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: kMintSurface,
                        borderRadius: BorderRadius.circular(kRadiusMedium),
                      ),
                      child: const Icon(
                        LucideIcons.pill,
                        size: 18,
                        color: kForest,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: kInk,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            dosage,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: kSageMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    StatusBadge(status: status, compact: true),
                    const SizedBox(width: 2),
                    const Icon(
                      LucideIcons.chevronRight,
                      size: 15,
                      color: kSageMuted,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
