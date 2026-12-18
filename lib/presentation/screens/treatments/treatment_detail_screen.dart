import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/demo/demo_adherence.dart';
import 'package:medyla/core/demo/demo_treatments.dart';
import 'package:medyla/domain/entities/dose_event.dart';
import 'package:medyla/core/theme/app_theme.dart';
import 'package:medyla/presentation/widgets/common/circle_icon_button.dart';
import 'package:medyla/presentation/widgets/common/progress_ring.dart';
import 'package:medyla/presentation/widgets/common/segmented_tabs.dart';

/// Détail d'un traitement (U6) : en-tête, onglets Infos / Historique /
/// Observance / Stock et action principale.
class TreatmentDetailScreen extends StatefulWidget {
  const TreatmentDetailScreen({required this.id, super.key});

  final String id;

  @override
  State<TreatmentDetailScreen> createState() => _TreatmentDetailScreenState();
}

class _TreatmentDetailScreenState extends State<TreatmentDetailScreen> {
  late final DateTime _today;
  late final DemoTreatment? _treatment;

  int _tab = 0;
  bool _takenToday = false;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _today = DateTime(now.year, now.month, now.day);
    _treatment = demoTreatmentById(widget.id);
  }

  void _soon() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Bientôt disponible'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: kInk,
        elevation: 0,
        duration: const Duration(milliseconds: 1400),
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 92),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _markTaken() {
    if (_takenToday) return;
    setState(() => _takenToday = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Prise enregistrée pour aujourd\'hui'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: kForest,
        elevation: 0,
        duration: const Duration(milliseconds: 1600),
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 92),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final treatment = _treatment;

    if (treatment == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(LucideIcons.chevronLeft),
            tooltip: 'Retour',
            onPressed: () => Navigator.of(context).maybePop(),
          ),
          title: const Text('Traitement'),
        ),
        body: const Center(
          child: Text(
            'Traitement introuvable',
            style: TextStyle(fontSize: 14, color: kSageMuted),
          ),
        ),
      );
    }

    final state = treatment.stateAt(_today);

    return Scaffold(
      backgroundColor: kSurfaceCream,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          children: [
            _TopBar(onEdit: _soon),
            const SizedBox(height: 8),
            _HeroCard(
              treatment: treatment,
              state: state,
              today: _today,
            ),
            const SizedBox(height: 16),
            SegmentedTabs(
              labels: const ['Infos', 'Historique', 'Observance', 'Stock'],
              selectedIndex: _tab,
              onChanged: (index) => setState(() => _tab = index),
              fontSize: 11,
            ),
            const SizedBox(height: 16),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: KeyedSubtree(
                key: ValueKey(_tab),
                child: switch (_tab) {
                  0 => _InfosTab(treatment: treatment),
                  1 => _HistoryTab(treatment: treatment, today: _today),
                  2 => _AdherenceTab(treatment: treatment, today: _today),
                  _ => _StockTab(treatment: treatment, state: state),
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _ActionBar(
        state: state,
        takenToday: _takenToday,
        startsAt: treatment.startsAt,
        onMarkTaken: _markTaken,
        onEdit: _soon,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// En-tête
// ─────────────────────────────────────────────────────────────
class _TopBar extends StatelessWidget {
  const _TopBar({required this.onEdit});

  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleIconButton(
          icon: LucideIcons.chevronLeft,
          tooltip: 'Retour',
          background: kSurface,
          foreground: kInk,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        const Spacer(),
        CircleIconButton(
          icon: LucideIcons.pencil,
          tooltip: 'Modifier',
          background: kSurface,
          foreground: kInk,
          onPressed: onEdit,
        ),
        const SizedBox(width: 8),
        CircleIconButton(
          icon: LucideIcons.ellipsis,
          tooltip: 'Plus d\'options',
          background: kSurface,
          foreground: kInk,
          onPressed: onEdit,
        ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.treatment,
    required this.state,
    required this.today,
  });

  final DemoTreatment treatment;
  final DemoTreatmentState state;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final dose = treatment.doseFor(today);

    final (eyebrow, value, detail) = switch (state) {
      DemoTreatmentState.pending => (
        'Début du traitement',
        treatment.startsAt == null ? '—' : _shortDate(treatment.startsAt!),
        'dans ${_daysUntil(treatment.startsAt!, today)} jours',
      ),
      DemoTreatmentState.finished => (
        'Traitement terminé',
        treatment.endsAt == null ? '—' : _shortDate(treatment.endsAt!),
        'Historique et bilan disponibles',
      ),
      DemoTreatmentState.active => (
        'Prochaine prise',
        dose == null ? '—' : dose.time,
        dose == null
            ? '${treatment.dosage} par prise'
            : dose.prefix == 'Demain'
            ? 'Demain · ${treatment.dosage}'
            : 'dans ${_humanDuration(_minutesUntil(dose.time))} · ${treatment.dosage}',
      ),
    };

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(kRadiusXLarge),
        gradient: const LinearGradient(
          colors: [kMintSurface, Color(0xFFF8FBF7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: kForest.withValues(alpha: 0.07),
            blurRadius: 22,
            offset: const Offset(0, 9),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: kSurface,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: kForest.withValues(alpha: 0.10),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Icon(
                  LucideIcons.pill,
                  size: 20,
                  color: state == DemoTreatmentState.finished
                      ? kSageMuted
                      : kForest,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      treatment.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: kInk,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${treatment.dosage} · ${treatment.form}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: kSageMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _StatePill(state: state),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      eyebrow.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                        color: kSageMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.8,
                        height: 1.1,
                        color: state == DemoTreatmentState.finished
                            ? kSageMuted
                            : kInk,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      detail,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: kSageMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _AdherenceBadge(treatment: treatment, state: state),
            ],
          ),
        ],
      ),
    );
  }
}

class _AdherenceBadge extends StatelessWidget {
  const _AdherenceBadge({required this.treatment, required this.state});

  final DemoTreatment treatment;
  final DemoTreatmentState state;

  @override
  Widget build(BuildContext context) {
    if (state == DemoTreatmentState.pending) {
      return Container(
        width: 54,
        height: 54,
        decoration: const BoxDecoration(
          color: kSurface,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          LucideIcons.calendarClock,
          size: 20,
          color: kAmberInk,
        ),
      );
    }

    final percent = (treatment.adherence * 100).round();

    return ProgressRing(
      value: treatment.adherence,
      size: 54,
      strokeWidth: 5.5,
      color: state == DemoTreatmentState.finished ? kSageMuted : kSagePrimary,
      trackColor: kSurface,
      child: Text(
        '$percent%',
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.2,
          color: state == DemoTreatmentState.finished ? kSageMuted : kForest,
        ),
      ),
    );
  }
}

class _StatePill extends StatelessWidget {
  const _StatePill({required this.state});

  final DemoTreatmentState state;

  @override
  Widget build(BuildContext context) {
    final (label, dot, foreground) = switch (state) {
      DemoTreatmentState.active => ('En cours', kForest, kForest),
      DemoTreatmentState.pending => ('En attente', kAmber, kAmberInk),
      DemoTreatmentState.finished => (
        'Terminé',
        kSageMuted.withValues(alpha: 0.55),
        kSageMuted,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: kSurface.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Infos
// ─────────────────────────────────────────────────────────────
class _InfosTab extends StatelessWidget {
  const _InfosTab({required this.treatment});

  final DemoTreatment treatment;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Panel(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _InfoCell(
                      label: 'Forme',
                      value: treatment.form,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _InfoCell(
                      label: 'Dosage',
                      value: '${treatment.dosage} / prise',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _InfoCell(
                      label: 'Fréquence',
                      value: treatment.frequencyLabel,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _InfoCell(
                      label: 'Renouvellements',
                      value: treatment.renewalsLeft > 0
                          ? '${treatment.renewalsLeft} restant'
                                '${treatment.renewalsLeft > 1 ? 's' : ''}'
                          : 'Aucun',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: kHairline),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _InfoCell(
                      label: 'Début',
                      value: treatment.startsAt == null
                          ? '—'
                          : _formatDate(treatment.startsAt!),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _InfoCell(
                      label: 'Fin',
                      value: treatment.endsAt == null
                          ? '—'
                          : _formatDate(treatment.endsAt!),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const _SectionLabel('Horaires'),
        const SizedBox(height: 9),
        _Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: treatment.times
                    .map(
                      (time) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: kSurfaceVariant,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          time,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: kInk,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    LucideIcons.repeat,
                    size: 12,
                    color: kSageMuted,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    treatment.frequencyLabelOverride == null
                        ? '${treatment.perDay} prises planifiées chaque jour'
                        : 'À prendre uniquement si besoin',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: kSageMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const _SectionLabel('Consignes'),
        const SizedBox(height: 9),
        _Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: kMintSurface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      LucideIcons.messageSquareText,
                      size: 13,
                      color: kForest,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      treatment.instructions,
                      style: const TextStyle(
                        fontSize: 12.5,
                        height: 1.55,
                        fontWeight: FontWeight.w500,
                        color: kInk,
                      ),
                    ),
                  ),
                ],
              ),
              if (treatment.notes.isNotEmpty) ...[
                const SizedBox(height: 14),
                const Divider(height: 1, color: kHairline),
                const SizedBox(height: 12),
                Text(
                  treatment.notes,
                  style: const TextStyle(
                    fontSize: 11.5,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                    color: kSageMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
        const _SectionLabel('Prescripteur'),
        const SizedBox(height: 9),
        _Panel(
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: kMintSurface,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  _initials(treatment.prescriber),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: kForest,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      treatment.prescriber,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: kInk,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      treatment.specialty,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: kSageMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: kSurfaceVariant,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  treatment.priority,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: kSageMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoCell extends StatelessWidget {
  const _InfoCell({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
            color: kSageMuted,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: kInk,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Historique
// ─────────────────────────────────────────────────────────────
class _HistoryTab extends StatelessWidget {
  const _HistoryTab({required this.treatment, required this.today});

  final DemoTreatment treatment;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final records = [...treatment.history]
      ..sort((a, b) {
        final byDay = b.dayOffset.compareTo(a.dayOffset);
        if (byDay != 0) return byDay;
        return b.time.compareTo(a.time);
      });

    if (records.isEmpty) {
      final startsAt = treatment.startsAt;
      return _Panel(
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: kSurfaceVariant,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                LucideIcons.history,
                size: 20,
                color: kSageMuted,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Aucune prise enregistrée',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: kInk,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              startsAt != null
                  ? 'Le suivi débutera le ${_formatDate(startsAt)}.'
                  : 'Les prises apparaîtront ici.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11.5,
                height: 1.45,
                color: kSageMuted,
              ),
            ),
          ],
        ),
      );
    }

    final groups = <int, List<DemoDoseRecord>>{};
    for (final record in records) {
      groups.putIfAbsent(record.dayOffset, () => []).add(record);
    }
    final entries = groups.entries.toList();

    return Column(
      children: [
        for (var g = 0; g < entries.length; g++) ...[
          if (g > 0) const SizedBox(height: 12),
          _DayHistoryPanel(entry: entries[g], today: today),
        ],
      ],
    );
  }
}

/// Une journée d'historique : en-tête de date et une tuile par prise.
class _DayHistoryPanel extends StatelessWidget {
  const _DayHistoryPanel({required this.entry, required this.today});

  final MapEntry<int, List<DemoDoseRecord>> entry;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final records = entry.value;

    return _Panel(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 14),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _dayLabel(entry.key, today),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.1,
                    color: kInk,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: kSurfaceVariant,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Text(
                  _takenSummary(records),
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: kSageMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < records.length; i++) ...[
            if (i > 0) const SizedBox(height: 6),
            _DoseTile(record: records[i]),
          ],
        ],
      ),
    );
  }
}

/// Ligne de prise façon « tâche » : pastille de statut, heure et note.
class _DoseTile extends StatelessWidget {
  const _DoseTile({required this.record});

  final DemoDoseRecord record;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, icon) = switch (record.status) {
      DoseStatus.taken => (kMintSurface, kForest, LucideIcons.check),
      DoseStatus.partial => (
        kAmberSoft,
        kAmberInk,
        LucideIcons.circleDashed,
      ),
      DoseStatus.missed => (kDangerSoft, kDanger, LucideIcons.x),
      DoseStatus.skipped => (
        kAmberSoft,
        kAmberInk,
        LucideIcons.skipForward,
      ),
      DoseStatus.snoozed => (
        kSkySoft,
        const Color(0xFF3F6F95),
        LucideIcons.alarmClock,
      ),
      DoseStatus.pending => (
        kSurfaceVariant,
        kSageMuted,
        LucideIcons.clock,
      ),
    };

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 9, 12, 9),
      decoration: BoxDecoration(
        color: kSurfaceVariant.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 13, color: foreground),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      record.time,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: kInk,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      record.status.label,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: foreground,
                      ),
                    ),
                  ],
                ),
                if (record.note != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    record.note!,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w500,
                      color: kSageMuted,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Observance
// ─────────────────────────────────────────────────────────────
class _AdherenceTab extends StatelessWidget {
  const _AdherenceTab({required this.treatment, required this.today});

  final DemoTreatment treatment;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final scheduled = 28;
    final taken = (treatment.adherence * scheduled).round();
    final missed = scheduled - taken;
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final rangeStart = monday.subtract(const Duration(days: 21));
    final rangeEnd = rangeStart.add(const Duration(days: 27));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Panel(
          child: Column(
            children: [
              ProgressRing(
                value: treatment.adherence,
                size: 108,
                strokeWidth: 9,
                color: treatment.stateAt(today) == DemoTreatmentState.finished
                    ? kSageMuted
                    : kSagePrimary,
                trackColor: kSurfaceVariant,
                child: Text(
                  '${(treatment.adherence * 100).round()} %',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.6,
                    color: kInk,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Observance sur 30 jours',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: kInk,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                treatment.stateAt(today) == DemoTreatmentState.pending
                    ? 'Le traitement n\'a pas encore commencé'
                    : 'Sur les prises planifiées du traitement',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11,
                  color: kSageMuted,
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: kHairline),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _Stat(
                      value: '$taken',
                      label: 'Prises',
                      accent: kForest,
                    ),
                  ),
                  const _StatDivider(),
                  Expanded(
                    child: _Stat(
                      value: '${treatment.streak} j',
                      label: 'Série',
                      accent: kForest,
                    ),
                  ),
                  const _StatDivider(),
                  Expanded(
                    child: _Stat(
                      value: '$missed',
                      label: 'Oubliées',
                      accent: missed > 0 ? kDanger : kSageMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const _SectionLabel('4 dernières semaines'),
            const Spacer(),
            Text(
              '${_shortDate(rangeStart)} – ${_shortDate(rangeEnd)}',
              style: const TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
                color: kSageMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 9),
        _Panel(
          child: Column(
            children: [
              _AdherenceGrid(today: today),
              const SizedBox(height: 12),
              const Text(
                'Une case = un jour. La couleur résume les prises ; la case '
                'entourée est aujourd\'hui.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9.5,
                  height: 1.45,
                  color: kSageMuted,
                ),
              ),
              const SizedBox(height: 12),
              const Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 6,
                children: [
                  _HeatLegend(color: kSagePrimary, label: 'Toutes prises'),
                  _HeatLegend(color: kAmber, label: 'Partiel'),
                  _HeatLegend(color: kDoseMissed, label: 'Manqué'),
                  _HeatLegend(
                    color: kSurfaceVariant,
                    label: 'Non prévu',
                    outlined: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.value,
    required this.label,
    required this.accent,
  });

  final String value;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
            color: accent,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 8.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.7,
            color: kSageMuted,
          ),
        ),
      ],
    );
  }
}

class _StatDivider extends StatelessWidget {
  const _StatDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 28, color: kHairline);
  }
}

class _AdherenceGrid extends StatelessWidget {
  const _AdherenceGrid({required this.today});

  final DateTime today;

  static const _labels = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    final monday = today.subtract(Duration(days: today.weekday - 1));
    final start = monday.subtract(const Duration(days: 21));
    final days = List.generate(28, (i) => start.add(Duration(days: i)));

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 6.0;
        const columns = 7;
        final size =
            ((constraints.maxWidth - spacing * (columns - 1)) / columns).clamp(
              24.0,
              34.0,
            );

        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var col = 0; col < columns; col++) ...[
                  if (col > 0) const SizedBox(width: spacing),
                  SizedBox(
                    width: size,
                    child: Text(
                      _labels[col],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.w700,
                        color: kSageMuted,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 6),
            for (var row = 0; row < 4; row++)
              Padding(
                padding: EdgeInsets.only(bottom: row == 3 ? 0 : spacing),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var col = 0; col < columns; col++) ...[
                      if (col > 0) const SizedBox(width: spacing),
                      _HeatCell(
                        size: size,
                        day: days[row * columns + col],
                        adherence: demoAdherenceFor(
                          days[row * columns + col],
                          now: today,
                        ),
                        isToday: _sameDay(
                          days[row * columns + col],
                          today,
                        ),
                        isFuture: days[row * columns + col].isAfter(today),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _HeatCell extends StatelessWidget {
  const _HeatCell({
    required this.size,
    required this.day,
    required this.adherence,
    required this.isToday,
    required this.isFuture,
  });

  final double size;
  final DateTime day;
  final DayAdherence adherence;
  final bool isToday;
  final bool isFuture;

  @override
  Widget build(BuildContext context) {
    final (color, textColor) = isFuture
        ? (
            kSurfaceVariant.withValues(alpha: 0.45),
            kSageMuted.withValues(alpha: 0.55),
          )
        : !adherence.scheduled
        ? (kSurfaceVariant, kSageMuted)
        : adherence.progress >= 0.75
        ? (kSagePrimary, kInk)
        : adherence.progress > 0
        ? (kAmber, kInk)
        : (kDoseMissed.withValues(alpha: 0.60), kDanger);

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(9),
        border: isToday
            ? Border.all(color: kForest, width: 1.4)
            : (!adherence.scheduled || isFuture)
            ? Border.all(color: kHairline)
            : null,
      ),
      child: Text(
        '${day.day}',
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}

class _HeatLegend extends StatelessWidget {
  const _HeatLegend({
    required this.color,
    required this.label,
    this.outlined = false,
  });

  final Color color;
  final String label;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
            border: outlined ? Border.all(color: kHairline) : null,
          ),
        ),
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

// ─────────────────────────────────────────────────────────────
// Stock
// ─────────────────────────────────────────────────────────────
class _StockTab extends StatelessWidget {
  const _StockTab({required this.treatment, required this.state});

  final DemoTreatment treatment;
  final DemoTreatmentState state;

  @override
  Widget build(BuildContext context) {
    final ratio = treatment.stockRatio;
    final units = treatment.stockUnits;
    final daysLeft = treatment.perDay == 0
        ? 0
        : (units / treatment.perDay).floor();
    final accent = treatment.lowStock
        ? kDanger
        : state == DemoTreatmentState.finished
        ? kSageMuted
        : kSagePrimary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$units',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -1.0,
                            height: 1.05,
                            color: state == DemoTreatmentState.finished
                                ? kSageMuted
                                : kInk,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'unités restantes sur ${treatment.stockTotal}',
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: kSageMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ProgressRing(
                    value: ratio,
                    size: 58,
                    strokeWidth: 6,
                    color: accent,
                    trackColor: kSurfaceVariant,
                    child: Text(
                      '${(ratio * 100).round()}%',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: treatment.lowStock ? kDanger : kForest,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: ratio,
                  minHeight: 6,
                  backgroundColor: kSurfaceVariant,
                  color: accent,
                ),
              ),
              const SizedBox(height: 18),
              const Divider(height: 1, color: kHairline),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _InfoCell(
                      label: 'Consommation',
                      value: '${treatment.perDay} / jour',
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _InfoCell(
                      label: 'Autonomie',
                      value: units == 0
                          ? 'Épuisé'
                          : '$daysLeft ${daysLeft > 1 ? 'jours' : 'jour'}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _InfoCell(
                      label: 'Seuil d\'alerte',
                      value: '20 %',
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _InfoCell(
                      label: 'Renouvellement',
                      value: treatment.renewalsLeft > 0
                          ? '${treatment.renewalsLeft} restant'
                                '${treatment.renewalsLeft > 1 ? 's' : ''}'
                          : 'Aucun',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (treatment.lowStock) ...[
          const SizedBox(height: 12),
          _StockAlert(units: units, daysLeft: daysLeft),
        ],
        if (state == DemoTreatmentState.finished) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kFooterSurface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: kHairline),
            ),
            child: const Row(
              children: [
                Icon(
                  LucideIcons.circleCheck,
                  size: 15,
                  color: kSageMuted,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Traitement terminé : le stock n\'est plus décompté.',
                    style: TextStyle(
                      fontSize: 11.5,
                      height: 1.4,
                      color: kSageMuted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => _showSoon(context),
            icon: const Icon(LucideIcons.packagePlus, size: 16),
            label: const Text('Ajuster le stock'),
            style: OutlinedButton.styleFrom(
              foregroundColor: kForest,
              side: const BorderSide(color: kHairline),
              minimumSize: const Size(0, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StockAlert extends StatelessWidget {
  const _StockAlert({required this.units, required this.daysLeft});

  final int units;
  final int daysLeft;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kDangerSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            LucideIcons.triangleAlert,
            size: 16,
            color: kDanger,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Stock faible',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: kDanger,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  units == 0
                      ? 'Le stock est épuisé. Pensez à renouveler l\'ordonnance.'
                      : 'Il reste $units unités, soit $daysLeft '
                            '${daysLeft > 1 ? 'jours' : 'jour'} de traitement.',
                  style: const TextStyle(
                    fontSize: 11.5,
                    height: 1.4,
                    color: kDanger,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Barre d'action
// ─────────────────────────────────────────────────────────────
class _ActionBar extends StatelessWidget {
  const _ActionBar({
    required this.state,
    required this.takenToday,
    required this.startsAt,
    required this.onMarkTaken,
    required this.onEdit,
  });

  final DemoTreatmentState state;
  final bool takenToday;
  final DateTime? startsAt;
  final VoidCallback onMarkTaken;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final canTake = state == DemoTreatmentState.active && !takenToday;

    final label = switch (state) {
      DemoTreatmentState.pending =>
        startsAt == null ? 'En attente' : 'Débute le ${_shortDate(startsAt!)}',
      DemoTreatmentState.finished => 'Traitement terminé',
      DemoTreatmentState.active =>
        takenToday ? 'Prise enregistrée' : 'Marquer comme pris',
    };

    final icon = switch (state) {
      DemoTreatmentState.pending => LucideIcons.calendarClock,
      DemoTreatmentState.finished => LucideIcons.circleCheck,
      DemoTreatmentState.active =>
        takenToday ? LucideIcons.circleCheck : LucideIcons.check,
    };

    return Container(
      decoration: const BoxDecoration(
        color: kSurface,
        border: Border(top: BorderSide(color: kHairline)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 50,
                child: FilledButton.icon(
                  onPressed: canTake ? onMarkTaken : null,
                  icon: Icon(icon, size: 17),
                  label: Text(label),
                  style: FilledButton.styleFrom(
                    backgroundColor: kForest,
                    foregroundColor: kSurface,
                    disabledBackgroundColor: kMintSurface,
                    disabledForegroundColor: kForest,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.1,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 50,
              height: 50,
              child: Material(
                color: kSurface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: kHairline),
                ),
                child: InkWell(
                  onTap: onEdit,
                  borderRadius: BorderRadius.circular(14),
                  child: const Icon(
                    LucideIcons.pencil,
                    size: 18,
                    color: kInk,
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

// ─────────────────────────────────────────────────────────────
// Primitives
// ─────────────────────────────────────────────────────────────
class _Panel extends StatelessWidget {
  const _Panel({
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kHairline),
        boxShadow: [
          BoxShadow(
            color: kForest.withValues(alpha: 0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        fontSize: 9.5,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.0,
        color: kSageMuted,
      ),
    );
  }
}

void _showSoon(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Text('Bientôt disponible'),
      behavior: SnackBarBehavior.floating,
      backgroundColor: kInk,
      elevation: 0,
      duration: const Duration(milliseconds: 1400),
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 92),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

// ─────────────────────────────────────────────────────────────
// Dates
// ─────────────────────────────────────────────────────────────
const _monthNames = [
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

const _monthShort = [
  'janv.',
  'févr.',
  'mars',
  'avr.',
  'mai',
  'juin',
  'juil.',
  'août',
  'sept.',
  'oct.',
  'nov.',
  'déc.',
];

const _weekdays = [
  'Lundi',
  'Mardi',
  'Mercredi',
  'Jeudi',
  'Vendredi',
  'Samedi',
  'Dimanche',
];

String _shortDate(DateTime date) =>
    '${date.day} ${_monthShort[date.month - 1]}';

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

String _formatDate(DateTime date) =>
    '${date.day} ${_monthShort[date.month - 1]} ${date.year}';

int _daysUntil(DateTime target, DateTime today) {
  final a = DateTime(today.year, today.month, today.day);
  final b = DateTime(target.year, target.month, target.day);
  return b.difference(a).inDays;
}

int _minutesUntil(String time) {
  final now = DateTime.now();
  final parts = time.split(':');
  final minutes = int.parse(parts[0]) * 60 + int.parse(parts[1]);
  return minutes - (now.hour * 60 + now.minute);
}

String _humanDuration(int minutes) {
  if (minutes <= 0) return 'quelques minutes';
  if (minutes < 60) return '$minutes min';
  final hours = minutes ~/ 60;
  final rest = minutes % 60;
  return rest == 0 ? '$hours h' : '$hours h ${rest.toString().padLeft(2, '0')}';
}

/// Résumé des prises réellement effectuées sur une journée.
String _takenSummary(List<DemoDoseRecord> records) {
  var taken = 0;
  var partial = 0;
  for (final record in records) {
    if (record.status == DoseStatus.taken) taken++;
    if (record.status == DoseStatus.partial) partial++;
  }
  final parts = <String>[
    if (taken > 0) '$taken ${taken > 1 ? 'prises' : 'prise'}',
    if (partial > 0) '$partial ${partial > 1 ? 'partielles' : 'partielle'}',
  ];
  if (parts.isEmpty) return 'Aucune prise';
  return parts.join(' · ');
}

String _dayLabel(int dayOffset, DateTime today) {
  if (dayOffset == 0) return 'Aujourd\'hui';
  if (dayOffset == -1) return 'Hier';
  final day = today.add(Duration(days: dayOffset));
  return '${_weekdays[day.weekday - 1]} ${day.day} ${_monthNames[day.month - 1]}';
}

String _initials(String name) {
  final parts = name
      .replaceAll('Dr ', '')
      .split(' ')
      .where((part) => part.isNotEmpty)
      .toList();
  if (parts.isEmpty) return '—';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
}
