import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/presentation/widgets/common/choice_chip.dart';

/// Types de fréquence proposés par le wizard d'ajout de traitement.
const List<String> kFrequencyTypes = [
  'Heures fixes',
  'Intervalle',
  'Fenêtres',
  'Jours précis',
  'Cycle',
  'Si besoin',
];

const _hourPresets = [
  '07:00',
  '08:00',
  '12:00',
  '14:00',
  '18:00',
  '20:00',
  '22:00',
];

const List<({String short, String full})> _dayChips = [
  (short: 'L', full: 'Lundi'),
  (short: 'M', full: 'Mardi'),
  (short: 'M', full: 'Mercredi'),
  (short: 'J', full: 'Jeudi'),
  (short: 'V', full: 'Vendredi'),
  (short: 'S', full: 'Samedi'),
  (short: 'D', full: 'Dimanche'),
];

const List<({String key, String label, IconData icon})> _windowOptions = [
  (key: 'matin', label: 'Matin', icon: LucideIcons.sunrise),
  (key: 'midi', label: 'Midi', icon: LucideIcons.sun),
  (key: 'soir', label: 'Soir', icon: LucideIcons.sunset),
  (key: 'coucher', label: 'Coucher', icon: LucideIcons.moon),
];

/// Formulaire éditable de configuration d'une fréquence de prise.
/// Affiche les réglages propres au type courant et remonte chaque modification.
class FrequencyConfigForm extends StatelessWidget {
  const FrequencyConfigForm({
    required this.type,
    required this.config,
    required this.onConfigUpdate,
    super.key,
  });

  final String type;
  final Map<String, dynamic> config;
  final ValueChanged<Map<String, dynamic>> onConfigUpdate;

  /// Configuration initiale d'un type de fréquence (nouvelle map mutable).
  static Map<String, dynamic> defaultConfig(String type) {
    return switch (type) {
      'Heures fixes' => {
        'hours': <String>[],
        'tolerance_min_before': 30,
        'tolerance_min_after': 60,
      },
      'Intervalle' => {'hours': 8},
      'Fenêtres' => {
        'windows': <String>['matin', 'soir'],
      },
      'Jours précis' => {
        'days': <int>[1, 3, 5],
      },
      'Cycle' => {'on_days': 21, 'off_days': 7},
      'Si besoin' => {'max_per_day': 3, 'min_interval_hours': 8},
      _ => <String, dynamic>{},
    };
  }

  /// Vrai si la configuration courante permet de valider l'étape.
  static bool isValid(String type, Map<String, dynamic> config) {
    return switch (type) {
      'Heures fixes' => _stringList(config['hours']).isNotEmpty,
      'Intervalle' => (config['hours'] as int? ?? 0) >= 2,
      'Fenêtres' => _stringList(config['windows']).isNotEmpty,
      'Jours précis' => _intList(config['days']).isNotEmpty,
      'Cycle' =>
        (config['on_days'] as int? ?? 0) >= 1 &&
            (config['off_days'] as int? ?? 0) >= 1,
      'Si besoin' =>
        (config['max_per_day'] as int? ?? 0) >= 1 &&
            (config['min_interval_hours'] as int? ?? 0) >= 2,
      _ => false,
    };
  }

  /// Résumé lisible de la fréquence pour l'étape finale.
  static String summary(String type, Map<String, dynamic> config) {
    return switch (type) {
      'Heures fixes' => _stringList(config['hours']).join(' · '),
      'Intervalle' => 'Toutes les ${config['hours']} h',
      'Fenêtres' =>
        _stringList(config['windows'])
            .map(
              (key) => _windowOptions
                  .firstWhere(
                    (option) => option.key == key,
                    orElse: () => _windowOptions.first,
                  )
                  .label,
            )
            .join(', '),
      'Jours précis' => _intList(
        config['days'],
      ).map((day) => _dayChips[day - 1].full).join(', '),
      'Cycle' =>
        '${config['on_days']} jours avec prise, '
            '${config['off_days']} jours de repos',
      'Si besoin' =>
        'Jusqu\'à ${config['max_per_day']} '
            '${(config['max_per_day'] as int? ?? 0) > 1 ? 'prises' : 'prise'} '
            'par jour, espacées de ${config['min_interval_hours']} h',
      _ => '',
    };
  }

  static List<String> _stringList(Object? value) =>
      value is List ? value.map((e) => '$e').toList() : const [];

  static List<int> _intList(Object? value) =>
      value is List ? value.map((e) => e as int).toList() : const [];

  @override
  Widget build(BuildContext context) {
    return switch (type) {
      'Heures fixes' => _HeuresFixesForm(
        config: config,
        onUpdate: onConfigUpdate,
      ),
      'Intervalle' => _IntervalleForm(config: config, onUpdate: onConfigUpdate),
      'Fenêtres' => _FenetresForm(config: config, onUpdate: onConfigUpdate),
      'Jours précis' => _JoursPrecisForm(
        config: config,
        onUpdate: onConfigUpdate,
      ),
      'Cycle' => _CycleForm(config: config, onUpdate: onConfigUpdate),
      'Si besoin' => _SiBesoinForm(config: config, onUpdate: onConfigUpdate),
      _ => const SizedBox.shrink(),
    };
  }
}

class _HeuresFixesForm extends StatelessWidget {
  const _HeuresFixesForm({required this.config, required this.onUpdate});

  final Map<String, dynamic> config;
  final ValueChanged<Map<String, dynamic>> onUpdate;

  @override
  Widget build(BuildContext context) {
    final hours = FrequencyConfigForm._stringList(config['hours']);
    final before = config['tolerance_min_before'] as int? ?? 30;
    final after = config['tolerance_min_after'] as int? ?? 60;

    void toggle(String hour) {
      final next = [...hours];
      if (next.contains(hour)) {
        next.remove(hour);
      } else {
        next.add(hour);
      }
      next.sort();
      onUpdate({...config, 'hours': next});
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel('Heures de prise'),
        AppChoiceWrap(
          children: [
            for (final hour in _hourPresets)
              AppChoiceChip(
                label: hour,
                semanticLabel: 'Heure $hour',
                selected: hours.contains(hour),
                onTap: () => toggle(hour),
              ),
          ],
        ),
        if (hours.isEmpty) ...[
          const SizedBox(height: 8),
          const _Hint('Sélectionnez au moins une heure.'),
        ],
        const SizedBox(height: 18),
        _StepperRow(
          label: 'Tolérance avant',
          value: '$before min',
          onDecrement: before > 0
              ? () => onUpdate({
                  ...config,
                  'tolerance_min_before': (before - 15).clamp(0, 120),
                })
              : null,
          onIncrement: before < 120
              ? () => onUpdate({
                  ...config,
                  'tolerance_min_before': (before + 15).clamp(0, 120),
                })
              : null,
        ),
        const SizedBox(height: 10),
        _StepperRow(
          label: 'Tolérance après',
          value: '$after min',
          onDecrement: after > 0
              ? () => onUpdate({
                  ...config,
                  'tolerance_min_after': (after - 15).clamp(0, 120),
                })
              : null,
          onIncrement: after < 120
              ? () => onUpdate({
                  ...config,
                  'tolerance_min_after': (after + 15).clamp(0, 120),
                })
              : null,
        ),
      ],
    );
  }
}

class _IntervalleForm extends StatelessWidget {
  const _IntervalleForm({required this.config, required this.onUpdate});

  final Map<String, dynamic> config;
  final ValueChanged<Map<String, dynamic>> onUpdate;

  @override
  Widget build(BuildContext context) {
    final hours = config['hours'] as int? ?? 8;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel('Rythme'),
        _StepperRow(
          label: 'Intervalle entre les prises',
          hint: 'Espacez chaque prise du même nombre d\'heures.',
          value: '$hours h',
          onDecrement: hours > 2
              ? () => onUpdate({...config, 'hours': hours - 2})
              : null,
          onIncrement: hours < 24
              ? () => onUpdate({...config, 'hours': hours + 2})
              : null,
        ),
      ],
    );
  }
}

class _FenetresForm extends StatelessWidget {
  const _FenetresForm({required this.config, required this.onUpdate});

  final Map<String, dynamic> config;
  final ValueChanged<Map<String, dynamic>> onUpdate;

  @override
  Widget build(BuildContext context) {
    final windows = FrequencyConfigForm._stringList(config['windows']);

    void toggle(String key) {
      final next = [...windows];
      if (next.contains(key)) {
        if (next.length == 1) return; // Toujours au moins une fenêtre.
        next.remove(key);
      } else {
        next.add(key);
      }
      // Conserve l'ordre chronologique des moments de la journée.
      next.sort(
        (a, b) => _windowOptions
            .indexWhere((o) => o.key == a)
            .compareTo(_windowOptions.indexWhere((o) => o.key == b)),
      );
      onUpdate({...config, 'windows': next});
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel('Moment de la journée'),
        AppChoiceWrap(
          children: [
            for (final option in _windowOptions)
              AppChoiceChip(
                label: option.label,
                icon: option.icon,
                selected: windows.contains(option.key),
                onTap: () => toggle(option.key),
              ),
          ],
        ),
      ],
    );
  }
}

class _JoursPrecisForm extends StatelessWidget {
  const _JoursPrecisForm({required this.config, required this.onUpdate});

  final Map<String, dynamic> config;
  final ValueChanged<Map<String, dynamic>> onUpdate;

  @override
  Widget build(BuildContext context) {
    final days = FrequencyConfigForm._intList(config['days']);

    void toggle(int day) {
      final next = [...days];
      if (next.contains(day)) {
        if (next.length == 1) return; // Toujours au moins un jour.
        next.remove(day);
      } else {
        next.add(day);
      }
      next.sort();
      onUpdate({...config, 'days': next});
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel('Jours de prise'),
        AppChoiceWrap(
          children: [
            for (var i = 0; i < _dayChips.length; i++)
              AppChoiceChip(
                label: _dayChips[i].short,
                semanticLabel: _dayChips[i].full,
                selected: days.contains(i + 1),
                onTap: () => toggle(i + 1),
              ),
          ],
        ),
      ],
    );
  }
}

class _CycleForm extends StatelessWidget {
  const _CycleForm({required this.config, required this.onUpdate});

  final Map<String, dynamic> config;
  final ValueChanged<Map<String, dynamic>> onUpdate;

  @override
  Widget build(BuildContext context) {
    final onDays = config['on_days'] as int? ?? 21;
    final offDays = config['off_days'] as int? ?? 7;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel('Alternance'),
        _StepperRow(
          label: 'Jours avec prise',
          value: '$onDays j',
          onDecrement: onDays > 1
              ? () => onUpdate({...config, 'on_days': onDays - 1})
              : null,
          onIncrement: onDays < 90
              ? () => onUpdate({...config, 'on_days': onDays + 1})
              : null,
        ),
        const SizedBox(height: 10),
        _StepperRow(
          label: 'Jours de repos',
          value: '$offDays j',
          onDecrement: offDays > 1
              ? () => onUpdate({...config, 'off_days': offDays - 1})
              : null,
          onIncrement: offDays < 60
              ? () => onUpdate({...config, 'off_days': offDays + 1})
              : null,
        ),
      ],
    );
  }
}

class _SiBesoinForm extends StatelessWidget {
  const _SiBesoinForm({required this.config, required this.onUpdate});

  final Map<String, dynamic> config;
  final ValueChanged<Map<String, dynamic>> onUpdate;

  @override
  Widget build(BuildContext context) {
    final maxPerDay = config['max_per_day'] as int? ?? 3;
    final minInterval = config['min_interval_hours'] as int? ?? 8;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FieldLabel('Limites'),
        _StepperRow(
          label: 'Maximum par jour',
          value:
              '$maxPerDay '
              '${maxPerDay > 1 ? 'prises' : 'prise'}',
          onDecrement: maxPerDay > 1
              ? () => onUpdate({...config, 'max_per_day': maxPerDay - 1})
              : null,
          onIncrement: maxPerDay < 10
              ? () => onUpdate({...config, 'max_per_day': maxPerDay + 1})
              : null,
        ),
        const SizedBox(height: 10),
        _StepperRow(
          label: 'Intervalle minimum',
          value: '$minInterval h',
          onDecrement: minInterval > 2
              ? () => onUpdate({
                  ...config,
                  'min_interval_hours': minInterval - 2,
                })
              : null,
          onIncrement: minInterval < 24
              ? () => onUpdate({
                  ...config,
                  'min_interval_hours': minInterval + 2,
                })
              : null,
        ),
      ],
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.0,
          color: kSageMuted,
        ),
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w600,
        color: kAmberInk,
      ),
    );
  }
}

class _StepperRow extends StatelessWidget {
  const _StepperRow({
    required this.label,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
    this.hint,
  });

  final String label;
  final String? hint;
  final String value;
  final VoidCallback? onDecrement;
  final VoidCallback? onIncrement;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: kInk,
                ),
              ),
              if (hint != null) ...[
                const SizedBox(height: 2),
                Text(
                  hint!,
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
        const SizedBox(width: 10),
        _StepButton(
          icon: LucideIcons.minus,
          tooltip: 'Diminuer',
          onTap: onDecrement,
        ),
        SizedBox(
          width: 62,
          child: Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w800,
              color: kInk,
            ),
          ),
        ),
        _StepButton(
          icon: LucideIcons.plus,
          tooltip: 'Augmenter',
          onTap: onIncrement,
        ),
      ],
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: kSurface,
        shape: const CircleBorder(
          side: BorderSide(color: kHairline),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 30,
            height: 30,
            child: Icon(
              icon,
              size: 14,
              color: enabled ? kInk : kSageMuted.withValues(alpha: 0.35),
            ),
          ),
        ),
      ),
    );
  }
}
