import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/theme/app_theme.dart';
import 'package:medyla/domain/entities/dose_event.dart';

/// Badge de statut de dose (en attente, prise, manquée, sautée, repoussée,
/// partielle). Icônes d'interface (Lucide), jamais d'emoji.
class StatusBadge extends StatelessWidget {
  const StatusBadge({required this.status, super.key, this.compact = false});

  final DoseStatus status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final visual = _visualFor(status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: visual.background.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(kRadiusSmall + 4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(visual.icon, size: compact ? 12 : 14, color: visual.foreground),
          const SizedBox(width: 4),
          Text(
            status.label,
            style: TextStyle(
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.w600,
              color: visual.foreground,
            ),
          ),
        ],
      ),
    );
  }

  ({Color background, Color foreground, IconData icon}) _visualFor(
    DoseStatus status,
  ) {
    return switch (status) {
      DoseStatus.pending => (
        background: kDosePending,
        foreground: kTextSecondary,
        icon: LucideIcons.clock,
      ),
      DoseStatus.taken => (
        background: kDoseTaken,
        foreground: kSagePrimaryDark,
        icon: LucideIcons.circleCheck,
      ),
      DoseStatus.missed => (
        background: kDoseMissed,
        foreground: const Color(0xFFC62828),
        icon: LucideIcons.circleX,
      ),
      DoseStatus.skipped => (
        background: kDoseSkipped,
        foreground: const Color(0xFFE65100),
        icon: LucideIcons.skipForward,
      ),
      DoseStatus.snoozed => (
        background: kDoseSnoozed,
        foreground: const Color(0xFF1565C0),
        icon: LucideIcons.alarmClock,
      ),
      DoseStatus.partial => (
        background: kDosePartial,
        foreground: const Color(0xFFF9A825),
        icon: LucideIcons.circleDashed,
      ),
    };
  }
}
