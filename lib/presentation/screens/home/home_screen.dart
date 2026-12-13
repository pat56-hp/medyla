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

/// Écran d'accueil (U3).
///
/// Contenu statique pour validation UI : ligne de jours (ouverture du
/// calendrier en grand), carte principale, 3 statistiques, carousel
/// « Récemment ajoutés » et traitements du jour avec « Voir plus ».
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
          const SizedBox(height: 20),
          _WeekStrip(
            selectedDay: _selectedDay,
            onDayTap: (day) => setState(() => _selectedDay = day),
            onExpandTap: _openCalendar,
          ),
          const SizedBox(height: 20),
          const _MainStatCard(),
          const SizedBox(height: 12),
          const _StatsRow(),
          const SizedBox(height: 12),
          const _PageDots(),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Récemment ajoutés'),
          const SizedBox(height: 12),
          const _RecentCarousel(),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Traitements du jour',
            onTrailingTap: () => context.go('/treatments'),
          ),
          const SizedBox(height: 12),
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
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: kSagePrimaryLight,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            LucideIcons.pill,
            size: 18,
            color: kSagePrimaryDark,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'Medyla',
          style: theme.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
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
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: kShadowCardLight,
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.flame, size: 16, color: kDoseSkipped),
          const SizedBox(width: 4),
          Text(
            '1',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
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

  @override
  Widget build(BuildContext context) {
    final monday = selectedDay.subtract(
      Duration(days: selectedDay.weekday - 1),
    );
    final days = List.generate(
      7,
      (i) => DateTime(monday.year, monday.month, monday.day + i),
    );

    return Row(
      children: [
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(days.length, (i) {
              final day = days[i];
              final isSelected = _sameDay(day, selectedDay);
              final isPast = day.isBefore(_todayDate());

              return GestureDetector(
                onTap: () => onDayTap(day),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  children: [
                    Text(
                      _labels[i],
                      style: const TextStyle(
                        fontSize: 11,
                        color: kTextSecondary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected ? kSagePrimaryLight : kSurface,
                        border: Border.all(
                          color: isSelected
                              ? kSagePrimary
                              : isPast
                              ? kDoseMissed
                              : kDosePending,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        '${day.day}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isSelected ? kSagePrimaryDark : kTextPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onExpandTap,
          child: const Icon(
            LucideIcons.chevronDown,
            size: 18,
            color: kTextSecondary,
          ),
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
// Carte principale
// ─────────────────────────────────────────────────────────────
class _MainStatCard extends StatelessWidget {
  const _MainStatCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '3',
                      style: theme.textTheme.displayMedium?.copyWith(
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '/4',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: kTextSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Prises · Aujourd\'hui',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: kTextSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      LucideIcons.check,
                      size: 14,
                      color: kSagePrimaryDark,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '+1 par rapport à hier',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: kSagePrimaryDark,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const ProgressRing(
            value: 0.75,
            size: 92,
            strokeWidth: 12,
            child: Icon(
              LucideIcons.pill,
              size: 30,
              color: kSagePrimaryDark,
            ),
          ),
        ],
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
              value: '08:00',
              label: 'Prochaine',
              child: ProgressRing(
                value: 0.35,
                size: 44,
                strokeWidth: 6,
                child: Icon(
                  LucideIcons.clock,
                  size: 16,
                  color: kSagePrimaryDark,
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: _StatCard(
              value: '2h',
              label: 'Dernière prise',
              child: _BodyDot(),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: _StatCard(
              value: '41%',
              label: 'Stock',
              child: ProgressRing(
                value: 0.41,
                size: 44,
                strokeWidth: 6,
                child: Icon(
                  LucideIcons.pill,
                  size: 14,
                  color: kSagePrimaryDark,
                ),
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
    required this.child,
  });

  final String value;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 2,
            style: theme.textTheme.labelSmall?.copyWith(
              color: kTextSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Center(child: child),
        ],
      ),
    );
  }
}

class _BodyDot extends StatelessWidget {
  const _BodyDot();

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
              decoration: const BoxDecoration(
                color: kSagePrimary,
                shape: BoxShape.circle,
              ),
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
            color: i == 0 ? kTextPrimary : kDosePending,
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
    ('Doliprane', '500 mg · Comprimé'),
    ('Ibuprofène', '200 mg · Comprimé'),
    ('Amoxicilline', '1 g · Gélule'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 112,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: _items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final item = _items[i];
          return SizedBox(
            width: 280,
            child: AppCard(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  AppImage(
                    image: i == 0 ? const AssetImage('assets/icon.png') : null,
                    width: 64,
                    height: 64,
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
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.$2,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: kTextSecondary,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Icon(
                              LucideIcons.pill,
                              size: 12,
                              color: kSagePrimaryDark,
                            ),
                            const SizedBox(width: 3),
                            const Text('1 cp', style: TextStyle(fontSize: 11)),
                            const SizedBox(width: 10),
                            const Icon(
                              LucideIcons.clock,
                              size: 12,
                              color: kSagePrimaryDark,
                            ),
                            const SizedBox(width: 3),
                            const Text('8h', style: TextStyle(fontSize: 11)),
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

// ─────────────────────────────────────────────────────────────
// Traitements du jour
// ─────────────────────────────────────────────────────────────
class _TodayDoses extends StatelessWidget {
  const _TodayDoses();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _DoseTile(
          name: 'Doliprane',
          time: '08:00',
          dosage: '1 comprimé · 500 mg',
          status: DoseStatus.taken,
        ),
        SizedBox(height: 10),
        _DoseTile(
          name: 'Amoxicilline',
          time: '12:00',
          dosage: '1 gélule · 1 g',
          status: DoseStatus.pending,
        ),
      ],
    );
  }
}

class _DoseTile extends StatelessWidget {
  const _DoseTile({
    required this.name,
    required this.time,
    required this.dosage,
    required this.status,
  });

  final String name;
  final String time;
  final String dosage;
  final DoseStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: kSagePrimaryLight,
              borderRadius: BorderRadius.circular(kRadiusMedium),
            ),
            child: const Icon(
              LucideIcons.pill,
              size: 20,
              color: kSagePrimaryDark,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: theme.textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  '$time · $dosage',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: kTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          StatusBadge(status: status, compact: true),
        ],
      ),
    );
  }
}
