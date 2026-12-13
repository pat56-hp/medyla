import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/theme/app_theme.dart';
import 'package:medyla/domain/entities/dose_event.dart';
import 'package:medyla/presentation/widgets/common/app_card.dart';
import 'package:medyla/presentation/widgets/common/app_image.dart';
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
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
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
          const SectionHeader(title: 'Récemment ajoutés'),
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
            final isPast = day.isBefore(today);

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
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    curve: Curves.easeOut,
                    width: 38,
                    height: 38,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected ? kSagePrimary : kSurface,
                      border: Border.all(
                        color: isSelected
                            ? kSagePrimary
                            : isPast
                            ? kDoseMissed
                            : kDosePending,
                        width: 1.2,
                      ),
                    ),
                    child: Text(
                      '${day.day}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w800
                            : FontWeight.w500,
                        color: isSelected ? kSurface : kInk,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    width: 14,
                    height: 3,
                    decoration: BoxDecoration(
                      color: isPast
                          ? kDoseMissed
                          : isSelected
                          ? kSagePrimary
                          : kDosePending.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(2),
                    ),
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
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: const [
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
class _RecentCarousel extends StatelessWidget {
  const _RecentCarousel();

  static const _items = [
    ('Doliprane', '500 mg', '1 cp'),
    ('Ibuprofène', '200 mg', '1 cp'),
    ('Amoxicilline', '1 g', '1 gél'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 124,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: _items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final item = _items[i];
          return SizedBox(
            width: 300,
            child: AppCard(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  AppImage(
                    image: i == 0 ? const AssetImage('assets/icon.png') : null,
                    width: 80,
                    height: 80,
                    radius: kRadiusLarge,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.$1,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: kInk,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            _Chip(text: item.$2),
                            const SizedBox(width: 6),
                            _Chip(text: item.$3),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: kMintSurface,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: kForest,
        ),
      ),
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
