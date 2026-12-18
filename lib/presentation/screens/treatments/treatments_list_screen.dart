import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/demo/demo_treatments.dart';
import 'package:medyla/presentation/widgets/common/day_strip.dart';
import 'package:medyla/presentation/widgets/common/segmented_tabs.dart';

/// Écran liste des traitements (U4).
///
/// Ligne de jours (comme l'accueil), recherche instantanée + filtres avancés,
/// onglets de statut puis cartes compactes. La date sélectionnée pilote le
/// libellé de prise affiché sur chaque carte.
class TreatmentsListScreen extends StatefulWidget {
  const TreatmentsListScreen({super.key});

  @override
  State<TreatmentsListScreen> createState() => _TreatmentsListScreenState();
}

enum _TreatmentFilter { all, active, pending, finished }

enum _SortMode { schedule, name, stock }

enum _StockFilter { all, low, empty }

class _TreatmentsListScreenState extends State<TreatmentsListScreen> {
  final TextEditingController _searchController = TextEditingController();

  late final DateTime _today;
  late final List<DemoTreatment> _treatments;
  late DateTime _selectedDay;

  _TreatmentFilter _status = _TreatmentFilter.all;
  _SortMode _sort = _SortMode.schedule;
  _StockFilter _stockFilter = _StockFilter.all;
  bool _advancedOpen = false;

  String get _query => _searchController.text.trim();

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _today = DateTime(now.year, now.month, now.day);
    _selectedDay = _today;
    _treatments = demoTreatments();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openCalendar() async {
    final picked = await context.push<DateTime>('/calendar');
    if (picked != null && mounted) {
      setState(() => _selectedDay = picked);
    }
  }

  int get _activeCount => _treatments
      .where((t) => t.stateAt(_today) == DemoTreatmentState.active)
      .length;

  int get _pendingCount => _treatments
      .where((t) => t.stateAt(_today) == DemoTreatmentState.pending)
      .length;

  int get _finishedCount => _treatments
      .where((t) => t.stateAt(_today) == DemoTreatmentState.finished)
      .length;

  String get _summary {
    final parts = <String>[];
    if (_activeCount > 0) {
      parts.add('$_activeCount ${_activeCount > 1 ? 'actifs' : 'actif'}');
    }
    if (_pendingCount > 0) {
      parts.add('$_pendingCount en attente');
    }
    if (_finishedCount > 0) {
      parts.add(
        '$_finishedCount ${_finishedCount > 1 ? 'terminés' : 'terminé'}',
      );
    }
    return parts.join(' · ');
  }

  int get _advancedFilterCount {
    var count = 0;
    if (_sort != _SortMode.schedule) count++;
    if (_stockFilter != _StockFilter.all) count++;
    return count;
  }

  bool get _isFiltering =>
      _query.isNotEmpty ||
      _status != _TreatmentFilter.all ||
      _advancedFilterCount > 0;

  List<DemoTreatment> get _visibleTreatments {
    final query = _normalize(_query);

    final list = _treatments.where((item) {
      final matchesStatus = switch (_status) {
        _TreatmentFilter.all => true,
        _TreatmentFilter.active =>
          item.stateAt(_today) == DemoTreatmentState.active,
        _TreatmentFilter.pending =>
          item.stateAt(_today) == DemoTreatmentState.pending,
        _TreatmentFilter.finished =>
          item.stateAt(_today) == DemoTreatmentState.finished,
      };
      if (!matchesStatus) return false;

      if (query.isNotEmpty &&
          !_normalize(item.name).contains(query) &&
          !_normalize(item.dosageLabel).contains(query)) {
        return false;
      }

      return switch (_stockFilter) {
        _StockFilter.all => true,
        _StockFilter.low => item.active && item.stock > 0 && item.stock <= 0.2,
        _StockFilter.empty => item.stock <= 0,
      };
    }).toList();

    list.sort((a, b) {
      final rankA = a.stateAt(_today).index;
      final rankB = b.stateAt(_today).index;
      if (rankA != rankB) return rankA.compareTo(rankB);
      return switch (_sort) {
        _SortMode.schedule => a.nextMinutes.compareTo(b.nextMinutes),
        _SortMode.name => a.name.toLowerCase().compareTo(
          b.name.toLowerCase(),
        ),
        _SortMode.stock => a.stock.compareTo(b.stock),
      };
    });

    return list;
  }

  void _resetFilters() {
    _searchController.clear();
    setState(() {
      _status = _TreatmentFilter.all;
      _sort = _SortMode.schedule;
      _stockFilter = _StockFilter.all;
      _advancedOpen = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final visible = _visibleTreatments;

    return SafeArea(
      bottom: false,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 104),
          children: [
            Text(
              'Traitements',
              style: theme.textTheme.headlineLarge?.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.0,
                color: kInk,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              _summary,
              style: const TextStyle(fontSize: 12, color: kSageMuted),
            ),
            const SizedBox(height: 18),
            DayStrip(
              selectedDay: _selectedDay,
              onDayTap: (day) {
                FocusScope.of(context).unfocus();
                setState(() => _selectedDay = day);
              },
              onExpandTap: _openCalendar,
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _SearchField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    onClear: () {
                      _searchController.clear();
                      setState(() {});
                    },
                  ),
                ),
                const SizedBox(width: 10),
                _AdvancedFilterButton(
                  open: _advancedOpen,
                  activeCount: _advancedFilterCount,
                  onTap: () {
                    FocusScope.of(context).unfocus();
                    setState(() => _advancedOpen = !_advancedOpen);
                  },
                ),
              ],
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: _advancedOpen
                  ? Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: _AdvancedFilters(
                        sort: _sort,
                        stockFilter: _stockFilter,
                        onSortChanged: (value) => setState(() => _sort = value),
                        onStockChanged: (value) =>
                            setState(() => _stockFilter = value),
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
            const SizedBox(height: 16),
            SegmentedTabs(
              labels: const ['Tous', 'En cours', 'En attente', 'Terminés'],
              selectedIndex: _TreatmentFilter.values.indexOf(_status),
              onChanged: (index) => setState(
                () => _status = _TreatmentFilter.values[index],
              ),
            ),
            const SizedBox(height: 18),
            _DateHeader(
              label: _dateLabel(_selectedDay, _today),
              count: visible.length,
            ),
            const SizedBox(height: 12),
            if (visible.isEmpty)
              _EmptyState(filtering: _isFiltering, onReset: _resetFilters)
            else ...[
              for (var i = 0; i < visible.length; i++) ...[
                if (i > 0) const _DottedDivider(),
                _TreatmentCard(
                  item: visible[i],
                  day: _selectedDay,
                  today: _today,
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

/// Normalise un texte pour une recherche insensible aux accents/casse.
String _normalize(String value) {
  const accents = {
    'à': 'a',
    'â': 'a',
    'ä': 'a',
    'á': 'a',
    'ç': 'c',
    'é': 'e',
    'è': 'e',
    'ê': 'e',
    'ë': 'e',
    'î': 'i',
    'ï': 'i',
    'í': 'i',
    'ô': 'o',
    'ö': 'o',
    'ó': 'o',
    'ù': 'u',
    'û': 'u',
    'ü': 'u',
    'ú': 'u',
    'œ': 'oe',
  };
  final buffer = StringBuffer();
  for (final char in value.toLowerCase().split('')) {
    buffer.write(accents[char] ?? char);
  }
  return buffer.toString();
}

const _weekdays = [
  'Lundi',
  'Mardi',
  'Mercredi',
  'Jeudi',
  'Vendredi',
  'Samedi',
  'Dimanche',
];

const _months = [
  'janvier',
  'février',
  'mars',
  'avril',
  'mai',
  'juin',
  'juillet',
  'août',
  'septembre',
  'octobre',
  'novembre',
  'décembre',
];

/// « Aujourd'hui » ou « Mardi 16 décembre ».
String _dateLabel(DateTime day, DateTime today) {
  final target = DateTime(day.year, day.month, day.day);
  if (target == today) return "Aujourd'hui";
  return '${_weekdays[target.weekday - 1]} ${target.day} ${_months[target.month - 1]}';
}

/// « 8 déc. » pour la date de fin d'un traitement.
String _shortDate(DateTime day) =>
    '${day.day} ${_months[day.month - 1].substring(0, 3)}.';

/// Champ de recherche discret, aligné avec les surfaces de l'app.
class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kHairline),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.search, size: 16, color: kSageMuted),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              cursorColor: kForest,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: kInk,
              ),
              decoration: const InputDecoration(
                isCollapsed: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: 'Rechercher un traitement',
                hintStyle: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: kSageMuted,
                ),
              ),
            ),
          ),
          if (controller.text.isNotEmpty)
            GestureDetector(
              onTap: onClear,
              behavior: HitTestBehavior.opaque,
              child: const Padding(
                padding: EdgeInsets.only(left: 6),
                child: Icon(
                  LucideIcons.circleX,
                  size: 15,
                  color: kSageMuted,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Bouton d'ouverture des filtres avancés.
class _AdvancedFilterButton extends StatelessWidget {
  const _AdvancedFilterButton({
    required this.open,
    required this.activeCount,
    required this.onTap,
  });

  final bool open;
  final int activeCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final highlighted = open || activeCount > 0;

    return Tooltip(
      message: 'Filtres avancés',
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: highlighted ? kMintSurface : kSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: highlighted
                      ? kSagePrimary.withValues(alpha: 0.45)
                      : kHairline,
                ),
              ),
              child: Icon(
                LucideIcons.slidersHorizontal,
                size: 17,
                color: highlighted ? kForest : kInk,
              ),
            ),
            if (activeCount > 0)
              Positioned(
                top: -5,
                right: -5,
                child: Container(
                  width: 17,
                  height: 17,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: kForest,
                    shape: BoxShape.circle,
                    border: Border.all(color: kSurfaceCream, width: 2),
                  ),
                  child: Text(
                    '$activeCount',
                    style: const TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w800,
                      color: kSurface,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Panneau de filtres avancés, déplié sous la barre de recherche.
class _AdvancedFilters extends StatelessWidget {
  const _AdvancedFilters({
    required this.sort,
    required this.stockFilter,
    required this.onSortChanged,
    required this.onStockChanged,
  });

  final _SortMode sort;
  final _StockFilter stockFilter;
  final ValueChanged<_SortMode> onSortChanged;
  final ValueChanged<_StockFilter> onStockChanged;

  static const _sortLabels = {
    _SortMode.schedule: 'Prochaine prise',
    _SortMode.name: 'Nom',
    _SortMode.stock: 'Stock',
  };

  static const _stockLabels = {
    _StockFilter.all: 'Tous',
    _StockFilter.low: 'Stock faible',
    _StockFilter.empty: 'Épuisé',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 14),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kHairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _FilterLabel('Trier par'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: _sortLabels.entries
                .map(
                  (entry) => _FilterChipButton(
                    label: entry.value,
                    selected: sort == entry.key,
                    onTap: () => onSortChanged(entry.key),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 13),
          const _FilterLabel('Stock'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: _stockLabels.entries
                .map(
                  (entry) => _FilterChipButton(
                    label: entry.value,
                    selected: stockFilter == entry.key,
                    onTap: () => onStockChanged(entry.key),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _FilterLabel extends StatelessWidget {
  const _FilterLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontSize: 9.5,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.9,
        color: kSageMuted,
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? kMintSurface : kSurface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? kSagePrimary.withValues(alpha: 0.45) : kHairline,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            color: selected ? kForest : kSageMuted,
          ),
        ),
      ),
    );
  }
}

/// Date affichée + nombre de traitements correspondants.
class _DateHeader extends StatelessWidget {
  const _DateHeader({required this.label, required this.count});

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
            color: kSageMuted,
          ),
        ),
        const Spacer(),
        Text(
          count > 1 ? '$count traitements' : '$count traitement',
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: kSageMuted,
          ),
        ),
      ],
    );
  }
}

/// Séparateur en pointillés entre deux traitements.
class _DottedDivider extends StatelessWidget {
  const _DottedDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 12),
      child: SizedBox(
        height: 3,
        width: double.infinity,
        child: CustomPaint(painter: _DottedLinePainter()),
      ),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  const _DottedLinePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kSageMuted.withValues(alpha: 0.38)
      ..style = PaintingStyle.fill;

    const step = 6.0;
    const radius = 0.55;
    final centerY = size.height / 2;

    for (var x = step / 2; x < size.width; x += step) {
      canvas.drawCircle(Offset(x, centerY), radius, paint);
    }
  }

  @override
  bool shouldRepaint(_DottedLinePainter oldDelegate) => false;
}

/// Pastille de statut posée sur la pastille d'icône du traitement.
///
/// Le statut est une métadonnée du traitement : il ne partage pas la ligne
/// du nom, il se lit directement sur l'icône (teinte + point).
class _StatusIcon extends StatelessWidget {
  const _StatusIcon({required this.state});

  final DemoTreatmentState state;

  @override
  Widget build(BuildContext context) {
    final (label, background, foreground, badge, icon) = switch (state) {
      DemoTreatmentState.active => (
        'En cours',
        kMintSurface,
        kForest,
        kForest,
        LucideIcons.clock,
      ),
      DemoTreatmentState.pending => (
        'En attente',
        kAmberSoft,
        kAmberInk,
        kAmberInk,
        LucideIcons.calendarClock,
      ),
      DemoTreatmentState.finished => (
        'Terminé',
        kFooterSurface,
        kSageMuted,
        kSageMuted,
        LucideIcons.check,
      ),
    };

    return Semantics(
      label: 'Statut : $label',
      child: SizedBox(
        width: 30,
        height: 30,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(LucideIcons.pill, size: 15, color: foreground),
            ),
            Positioned(
              right: -3,
              bottom: -3,
              child: Container(
                width: 16.5,
                height: 16.5,
                decoration: BoxDecoration(
                  color: badge,
                  shape: BoxShape.circle,
                  border: Border.all(color: kSurface, width: 1.8),
                ),
                child: Icon(icon, size: 9.5, color: kSurface),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TreatmentCard extends StatelessWidget {
  const _TreatmentCard({
    required this.item,
    required this.day,
    required this.today,
  });

  final DemoTreatment item;
  final DateTime day;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = item.stateAt(today);
    final stockColor = item.lowStock
        ? kDanger
        : state == DemoTreatmentState.finished
        ? kSageMuted
        : kInk;
    final dose = item.doseFor(day);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kHairline),
        boxShadow: state == DemoTreatmentState.finished
            ? null
            : [
                BoxShadow(
                  color: kForest.withValues(alpha: 0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/treatments/${item.id}'),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 15, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _StatusIcon(state: state),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        item.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 16.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                          color: state == DemoTreatmentState.finished
                              ? kSageMuted
                              : kInk,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.only(left: 39),
                  child: Text(
                    item.dosageLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 12.5, color: kSageMuted),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Icon(
                      switch (state) {
                        DemoTreatmentState.active => LucideIcons.clock,
                        DemoTreatmentState.pending => LucideIcons.calendarClock,
                        DemoTreatmentState.finished => LucideIcons.circleCheck,
                      },
                      size: 13,
                      color: switch (state) {
                        DemoTreatmentState.active => kForest,
                        DemoTreatmentState.pending => kAmberInk,
                        DemoTreatmentState.finished => kSageMuted,
                      },
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: dose != null
                          ? Text.rich(
                              TextSpan(
                                text: '${dose.prefix} ',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w500,
                                  color: kSageMuted,
                                ),
                                children: [
                                  TextSpan(
                                    text: dose.time,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: kInk,
                                    ),
                                  ),
                                ],
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            )
                          : Text(
                              state == DemoTreatmentState.pending &&
                                      item.startsAt != null
                                  ? 'Débute le ${_shortDate(item.startsAt!)}'
                                  : item.endsAt != null
                                  ? 'Terminé le ${_shortDate(item.endsAt!)}'
                                  : 'Terminé',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: state == DemoTreatmentState.pending
                                    ? kAmberInk
                                    : kSageMuted,
                              ),
                            ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'STOCK',
                      style: TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.7,
                        color: kSageMuted.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(width: 7),
                    Text(
                      '${(item.stock * 100).round()} %',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                        color: stockColor,
                      ),
                    ),
                    const SizedBox(width: 5),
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
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.filtering, required this.onReset});

  final bool filtering;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 44),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: kSurface,
              shape: BoxShape.circle,
              border: Border.all(color: kHairline),
            ),
            child: Icon(
              filtering ? LucideIcons.searchX : LucideIcons.pill,
              size: 22,
              color: kSageMuted,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            filtering ? 'Aucun résultat' : 'Aucun traitement',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: kInk,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            filtering
                ? 'Ajustez la recherche ou réinitialisez les filtres.'
                : 'Ajoutez un traitement avec le bouton +',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: kSageMuted),
          ),
          if (filtering) ...[
            const SizedBox(height: 12),
            TextButton(
              onPressed: onReset,
              style: TextButton.styleFrom(
                foregroundColor: kForest,
                textStyle: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: const Text('Réinitialiser'),
            ),
          ],
        ],
      ),
    );
  }
}
