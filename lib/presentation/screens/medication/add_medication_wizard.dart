import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/demo/demo_medications.dart';
import 'package:medyla/domain/entities/medication.dart';
import 'package:medyla/presentation/widgets/common/choice_chip.dart';
import 'package:medyla/presentation/widgets/common/circle_icon_button.dart';
import 'package:medyla/presentation/widgets/common/segmented_tabs.dart';
import 'package:medyla/presentation/widgets/medication/frequency_config_form.dart';

/// Wizard d'ajout d'un traitement (U7) : 5 étapes — Médicament, Forme &
/// dosage, Fréquence, Dates & instructions, Résumé. Brouillon local, sans
/// persistance.
class AddMedicationWizard extends StatefulWidget {
  const AddMedicationWizard({super.key});

  @override
  State<AddMedicationWizard> createState() => _AddMedicationWizardState();
}

class _AddMedicationWizardState extends State<AddMedicationWizard> {
  static const int _stepCount = 5;
  static const _dosagePresets = [
    '200 mg',
    '250 mg',
    '500 mg',
    '1 g',
    '80 mg',
    '20 mg',
    '5 ml',
    '10 ml',
  ];

  int _step = 0;

  // Étape 1 — Médicament.
  int _medicationMode = 0; // 0 = catalogue, 1 = saisie manuelle.
  final _searchController = TextEditingController();
  final _manualNameController = TextEditingController();
  final _manualDciController = TextEditingController();
  DemoMedication? _selectedMedication;

  // Étape 2 — Forme & dosage.
  MedicationForm? _form;
  final _dosageController = TextEditingController();
  AdministrationRoute _route = AdministrationRoute.oral;

  // Étape 3 — Fréquence.
  String? _frequencyType;
  final Map<String, Map<String, dynamic>> _frequencyConfigs = {};

  // Étape 4 — Dates & instructions.
  late final DateTime _today;
  int _startChoice = 0; // 0 = aujourd'hui, 1 = demain, 2 = date choisie.
  DateTime? _customStart;
  int? _durationDays = 30; // null = sans fin.
  final _instructionsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _today = DateTime(now.year, now.month, now.day);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _manualNameController.dispose();
    _manualDciController.dispose();
    _dosageController.dispose();
    _instructionsController.dispose();
    super.dispose();
  }

  String get _medicationName => _medicationMode == 0
      ? (_selectedMedication?.name ?? '')
      : _manualNameController.text.trim();

  String get _medicationDci => _medicationMode == 0
      ? (_selectedMedication?.dci ?? '')
      : _manualDciController.text.trim();

  DateTime get _startDate => switch (_startChoice) {
    0 => _today,
    1 => DateTime(_today.year, _today.month, _today.day + 1),
    _ => _customStart ?? _today,
  };

  bool get _canContinue {
    switch (_step) {
      case 0:
        return _medicationName.isNotEmpty;
      case 1:
        return _form != null && _dosageController.text.trim().isNotEmpty;
      case 2:
        final type = _frequencyType;
        if (type == null) return false;
        return FrequencyConfigForm.isValid(type, _configFor(type));
      default:
        return true;
    }
  }

  Map<String, dynamic> _configFor(String type) =>
      _frequencyConfigs[type] ?? FrequencyConfigForm.defaultConfig(type);

  void _selectMedication(DemoMedication medication) {
    FocusScope.of(context).unfocus();
    setState(() {
      _selectedMedication = medication;
      _form = medication.form;
      _dosageController.text = medication.dosage;
      _route = medication.route;
    });
  }

  void _onFrequencyTypeChanged(String type) {
    setState(() {
      _frequencyType = type;
      _frequencyConfigs.putIfAbsent(
        type,
        () => FrequencyConfigForm.defaultConfig(type),
      );
    });
  }

  void _onFrequencyConfigChanged(String type, Map<String, dynamic> config) {
    setState(() => _frequencyConfigs[type] = config);
  }

  Future<void> _openDatePicker() async {
    FocusScope.of(context).unfocus();
    final picked = await showDialog<DateTime>(
      context: context,
      builder: (context) => _StartDateDialog(
        initialDate: _startDate,
        today: _today,
      ),
    );
    if (picked != null && mounted) {
      setState(() {
        _customStart = picked;
        _startChoice = 2;
      });
    }
  }

  void _handleBack() {
    if (_step > 0) {
      setState(() => _step--);
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _handleNext() {
    if (!_canContinue) return;
    FocusScope.of(context).unfocus();
    if (_step < _stepCount - 1) {
      setState(() => _step++);
      return;
    }
    // Confirmation puis retour : aucune persistance pour U7.
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Traitement ajouté'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: kForest,
        elevation: 0,
        duration: const Duration(milliseconds: 1800),
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 92),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) {
          setState(() => _step--);
        }
      },
      child: Scaffold(
        backgroundColor: kSurfaceCream,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _WizardHeader(
                step: _step,
                total: _stepCount,
                onBack: _handleBack,
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: KeyedSubtree(
                    key: ValueKey(_step),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      children: _stepChildren(),
                    ),
                  ),
                ),
              ),
              _WizardActionBar(
                label: _step == _stepCount - 1
                    ? 'Ajouter le traitement'
                    : 'Continuer',
                icon: _step == _stepCount - 1
                    ? LucideIcons.check
                    : LucideIcons.arrowRight,
                enabled: _canContinue,
                onPressed: _handleNext,
                onBack: _step > 0 ? _handleBack : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _stepChildren() {
    return switch (_step) {
      0 => _buildMedicationStep(),
      1 => _buildFormDosageStep(),
      2 => _buildFrequencyStep(),
      3 => _buildScheduleStep(),
      _ => _buildSummaryStep(),
    };
  }

  // ───────────────────────────────────────────────────────────
  // Étape 1 — Médicament
  // ───────────────────────────────────────────────────────────
  List<Widget> _buildMedicationStep() {
    return [
      const _StepHeading(
        title: 'Quel médicament ajoutez-vous ?',
        subtitle: 'Recherchez-le dans la liste ou saisissez-le manuellement.',
      ),
      const SizedBox(height: 18),
      SegmentedTabs(
        labels: const ['Catalogue', 'Saisie manuelle'],
        selectedIndex: _medicationMode,
        onChanged: (index) {
          FocusScope.of(context).unfocus();
          setState(() => _medicationMode = index);
        },
      ),
      const SizedBox(height: 14),
      if (_medicationMode == 0) ..._buildCatalog() else ..._buildManualEntry(),
    ];
  }

  List<Widget> _buildCatalog() {
    final results = searchDemoMedications(_searchController.text);
    return [
      _SearchField(
        controller: _searchController,
        hint: 'Nom ou molécule (DCI)',
        onChanged: (_) => setState(() {}),
        onClear: () {
          _searchController.clear();
          setState(() {});
        },
      ),
      const SizedBox(height: 12),
      if (results.isEmpty)
        const _EmptyCatalog()
      else
        _Panel(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (var i = 0; i < results.length; i++) ...[
                if (i > 0)
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: kHairline,
                    indent: 14,
                    endIndent: 14,
                  ),
                _MedicationRow(
                  medication: results[i],
                  selected: _selectedMedication?.name == results[i].name,
                  onTap: () => _selectMedication(results[i]),
                ),
              ],
            ],
          ),
        ),
    ];
  }

  List<Widget> _buildManualEntry() {
    return [
      _Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionLabel('Nom du médicament'),
            const SizedBox(height: 8),
            _AppTextField(
              controller: _manualNameController,
              hint: 'Ex. Doliprane 500 mg',
              textInputAction: TextInputAction.next,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            const _SectionLabel('Molécule (DCI) — facultatif'),
            const SizedBox(height: 8),
            _AppTextField(
              controller: _manualDciController,
              hint: 'Ex. Paracétamol',
              textInputAction: TextInputAction.done,
              onChanged: (_) => setState(() {}),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      const _InfoBanner(
        text:
            'Vous préciserez la forme, le dosage et la voie à l\'étape '
            'suivante.',
      ),
    ];
  }

  // ───────────────────────────────────────────────────────────
  // Étape 2 — Forme & dosage
  // ───────────────────────────────────────────────────────────
  List<Widget> _buildFormDosageStep() {
    final dosage = _dosageController.text.trim();
    return [
      const _StepHeading(
        title: 'Forme et dosage',
        subtitle: 'Précisez ce que vous prenez à chaque prise.',
      ),
      const SizedBox(height: 18),
      _Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionLabel('Forme'),
            const SizedBox(height: 10),
            AppChoiceWrap(
              children: [
                for (final form in MedicationForm.values)
                  AppChoiceChip(
                    label: form.label,
                    selected: _form == form,
                    onTap: () => setState(() => _form = form),
                  ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionLabel('Dosage par prise'),
            const SizedBox(height: 10),
            AppChoiceWrap(
              children: [
                for (final preset in _dosagePresets)
                  AppChoiceChip(
                    label: preset,
                    selected: dosage == preset,
                    onTap: () => setState(() {
                      _dosageController.text = preset;
                      _dosageController.selection = TextSelection.collapsed(
                        offset: preset.length,
                      );
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            _AppTextField(
              controller: _dosageController,
              hint: 'Saisir un dosage (ex. 500 mg)',
              onChanged: (_) => setState(() {}),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionLabel('Voie d\'administration'),
            const SizedBox(height: 10),
            AppChoiceWrap(
              children: [
                for (final route in AdministrationRoute.values)
                  AppChoiceChip(
                    label: route.label,
                    selected: _route == route,
                    onTap: () => setState(() => _route = route),
                  ),
              ],
            ),
          ],
        ),
      ),
    ];
  }

  // ───────────────────────────────────────────────────────────
  // Étape 3 — Fréquence
  // ───────────────────────────────────────────────────────────
  List<Widget> _buildFrequencyStep() {
    final type = _frequencyType;
    return [
      const _StepHeading(
        title: 'À quelle fréquence ?',
        subtitle: 'Choisissez le rythme des prises, puis ajustez les réglages.',
      ),
      const SizedBox(height: 18),
      const _SectionLabel('Type de fréquence'),
      const SizedBox(height: 10),
      AppChoiceWrap(
        children: [
          for (final option in kFrequencyTypes)
            AppChoiceChip(
              label: option,
              selected: type == option,
              onTap: () => _onFrequencyTypeChanged(option),
            ),
        ],
      ),
      const SizedBox(height: 14),
      if (type == null)
        const _Panel(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Row(
            children: [
              Icon(LucideIcons.info, size: 15, color: kSageMuted),
              SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Sélectionnez un type pour configurer les prises.',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: kSageMuted,
                  ),
                ),
              ),
            ],
          ),
        )
      else
        _Panel(
          child: FrequencyConfigForm(
            type: type,
            config: _configFor(type),
            onConfigUpdate: (config) => _onFrequencyConfigChanged(type, config),
          ),
        ),
    ];
  }

  // ───────────────────────────────────────────────────────────
  // Étape 4 — Dates & instructions
  // ───────────────────────────────────────────────────────────
  List<Widget> _buildScheduleStep() {
    final start = _startDate;
    final duration = _durationDays;
    final end = duration == null
        ? null
        : DateTime(start.year, start.month, start.day + duration - 1);
    final customLabel = _customStart == null
        ? 'Autre date'
        : _shortDate(_customStart!);

    return [
      const _StepHeading(
        title: 'Sur quelle période ?',
        subtitle: 'Définissez le début, la durée et vos consignes de prise.',
      ),
      const SizedBox(height: 18),
      _Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionLabel('Date de début'),
            const SizedBox(height: 10),
            AppChoiceWrap(
              children: [
                AppChoiceChip(
                  label: 'Aujourd\'hui',
                  selected: _startChoice == 0,
                  onTap: () => setState(() => _startChoice = 0),
                ),
                AppChoiceChip(
                  label: 'Demain',
                  selected: _startChoice == 1,
                  onTap: () => setState(() => _startChoice = 1),
                ),
                AppChoiceChip(
                  label: customLabel,
                  icon: LucideIcons.calendar,
                  selected: _startChoice == 2,
                  onTap: _openDatePicker,
                ),
              ],
            ),
            const SizedBox(height: 10),
            _Caption('Début le ${_longDate(start)}.'),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionLabel('Durée'),
            const SizedBox(height: 10),
            AppChoiceWrap(
              children: [
                for (final days in const [5, 7, 10, 30])
                  AppChoiceChip(
                    label: '$days jours',
                    selected: _durationDays == days,
                    onTap: () => setState(() => _durationDays = days),
                  ),
                AppChoiceChip(
                  label: 'Sans fin',
                  selected: _durationDays == null,
                  onTap: () => setState(() => _durationDays = null),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _Caption(
              end == null
                  ? 'Traitement continu, sans date de fin.'
                  : 'Jusqu\'au ${_longDate(end)} inclus.',
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      _Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionLabel('Instructions (facultatif)'),
            const SizedBox(height: 8),
            _AppTextField(
              controller: _instructionsController,
              hint: 'Ex. Au cours du repas, ne pas dépasser 3 prises par jour',
              maxLines: 3,
              textInputAction: TextInputAction.newline,
            ),
          ],
        ),
      ),
    ];
  }

  // ───────────────────────────────────────────────────────────
  // Étape 5 — Résumé
  // ───────────────────────────────────────────────────────────
  List<Widget> _buildSummaryStep() {
    final type = _frequencyType;
    final start = _startDate;
    final duration = _durationDays;
    final end = duration == null
        ? null
        : DateTime(start.year, start.month, start.day + duration - 1);
    final dci = _medicationDci;
    final dosage = _dosageController.text.trim();
    final instructions = _instructionsController.text.trim();

    return [
      const _StepHeading(
        title: 'Tout est prêt',
        subtitle: 'Vérifiez les informations avant d\'ajouter le traitement.',
      ),
      const SizedBox(height: 18),
      _SummaryHero(
        name: _medicationName,
        dci: dci,
        dosage: dosage,
        form: _form,
      ),
      const SizedBox(height: 12),
      _Panel(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SummarySection(
              title: 'Médicament',
              onEdit: () => setState(() => _step = 0),
              children: [
                _SummaryRow(label: 'Nom', value: _medicationName),
                if (dci.isNotEmpty) _SummaryRow(label: 'Molécule', value: dci),
              ],
            ),
            const _SectionDivider(),
            _SummarySection(
              title: 'Forme & dosage',
              onEdit: () => setState(() => _step = 1),
              children: [
                _SummaryRow(label: 'Forme', value: _form?.label ?? '—'),
                _SummaryRow(label: 'Dosage', value: dosage),
                _SummaryRow(label: 'Voie', value: _route.label),
              ],
            ),
            if (type != null) ...[
              const _SectionDivider(),
              _SummarySection(
                title: 'Fréquence',
                onEdit: () => setState(() => _step = 2),
                children: [
                  _SummaryRow(label: 'Rythme', value: type),
                  _SummaryRow(
                    label: 'Réglage',
                    value: FrequencyConfigForm.summary(type, _configFor(type)),
                  ),
                ],
              ),
            ],
            const _SectionDivider(),
            _SummarySection(
              title: 'Période',
              onEdit: () => setState(() => _step = 3),
              children: [
                _SummaryRow(label: 'Début', value: _longDate(start)),
                _SummaryRow(
                  label: 'Durée',
                  value: duration == null ? 'Sans fin' : '$duration jours',
                ),
                if (end != null)
                  _SummaryRow(label: 'Fin', value: _longDate(end)),
              ],
            ),
            if (instructions.isNotEmpty) ...[
              const _SectionDivider(),
              _SummarySection(
                title: 'Instructions',
                onEdit: () => setState(() => _step = 3),
                children: [
                  _SummaryRow(label: 'Consignes', value: instructions),
                ],
              ),
            ],
          ],
        ),
      ),
    ];
  }
}

// ─────────────────────────────────────────────────────────────
// En-tête et barre d'action
// ─────────────────────────────────────────────────────────────
class _WizardHeader extends StatelessWidget {
  const _WizardHeader({
    required this.step,
    required this.total,
    required this.onBack,
  });

  final int step;
  final int total;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleIconButton(
                icon: LucideIcons.chevronLeft,
                tooltip: 'Retour',
                background: kSurface,
                foreground: kInk,
                onPressed: onBack,
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Nouveau traitement',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                    color: kInk,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Semantics(
                  label: 'Progression : étape ${step + 1} sur $total',
                  child: Row(
                    children: [
                      for (var i = 0; i < total; i++) ...[
                        if (i > 0) const SizedBox(width: 5),
                        Expanded(
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            height: 4,
                            decoration: BoxDecoration(
                              color: i < step
                                  ? kSagePrimary
                                  : i == step
                                  ? kForest
                                  : kHairline,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Étape ${step + 1} sur $total',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: kSageMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WizardActionBar extends StatelessWidget {
  const _WizardActionBar({
    required this.label,
    required this.icon,
    required this.enabled,
    required this.onPressed,
    this.onBack,
  });

  final String label;
  final IconData icon;
  final bool enabled;
  final VoidCallback onPressed;

  /// Bouton retour affiché à côté de l'action principale à partir de l'étape 2.
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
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
            if (onBack != null) ...[
              Tooltip(
                message: 'Étape précédente',
                child: Semantics(
                  button: true,
                  label: 'Retour à l\'étape précédente',
                  child: SizedBox(
                    width: 50,
                    height: 50,
                    child: Material(
                      color: kSurface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: kHairline),
                      ),
                      child: InkWell(
                        onTap: onBack,
                        borderRadius: BorderRadius.circular(14),
                        child: const Icon(
                          LucideIcons.chevronLeft,
                          size: 19,
                          color: kInk,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: SizedBox(
                height: 50,
                child: FilledButton.icon(
                  onPressed: enabled ? onPressed : null,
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
          ],
        ),
      ),
    );
  }
}

class _StepHeading extends StatelessWidget {
  const _StepHeading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            height: 1.15,
            color: kInk,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w500,
            height: 1.45,
            color: kSageMuted,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Étape 1 — lignes du catalogue
// ─────────────────────────────────────────────────────────────
class _MedicationRow extends StatelessWidget {
  const _MedicationRow({
    required this.medication,
    required this.selected,
    required this.onTap,
  });

  final DemoMedication medication;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected
            ? kMintSurface.withValues(alpha: 0.55)
            : Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 11, 12, 11),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: selected ? kSurface : kSurfaceVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    _formIcon(medication.form),
                    size: 16,
                    color: kForest,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medication.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.1,
                          color: kInk,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${medication.dci} · ${medication.dosage} · '
                        '${medication.form.label}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: kSageMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  selected ? LucideIcons.circleCheck : LucideIcons.circle,
                  size: 18,
                  color: selected
                      ? kForest
                      : kSageMuted.withValues(alpha: 0.45),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyCatalog extends StatelessWidget {
  const _EmptyCatalog();

  @override
  Widget build(BuildContext context) {
    return _Panel(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: kSurfaceVariant,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              LucideIcons.search,
              size: 17,
              color: kSageMuted,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Aucun médicament trouvé',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: kInk,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Essayez un autre nom ou passez en saisie manuelle.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.5,
              height: 1.4,
              fontWeight: FontWeight.w500,
              color: kSageMuted,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Résumé
// ─────────────────────────────────────────────────────────────
class _SummaryHero extends StatelessWidget {
  const _SummaryHero({
    required this.name,
    required this.dci,
    required this.dosage,
    required this.form,
  });

  final String name;
  final String dci;
  final String dosage;
  final MedicationForm? form;

  @override
  Widget build(BuildContext context) {
    final parts = [
      if (dci.isNotEmpty) dci,
      if (dosage.isNotEmpty) dosage,
      if (form != null) form!.label,
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kMintSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kHairline),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: kSurface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(_formIcon(form), size: 20, color: kForest),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: kInk,
                  ),
                ),
                if (parts.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Text(
                    parts.join(' · '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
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

class _SummarySection extends StatelessWidget {
  const _SummarySection({
    required this.title,
    required this.onEdit,
    required this.children,
  });

  final String title;
  final VoidCallback onEdit;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: _SectionLabel(title)),
            Semantics(
              button: true,
              label: 'Modifier $title',
              child: InkWell(
                onTap: onEdit,
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 2,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(LucideIcons.pencil, size: 11, color: kForest),
                      SizedBox(width: 4),
                      Text(
                        'Modifier',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: kForest,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 86,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                height: 1.35,
                color: kSageMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                height: 1.35,
                color: kInk,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Container(height: 1, color: kHairline),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Sélecteur de date (dialogue français, aligné sur le design)
// ─────────────────────────────────────────────────────────────
class _StartDateDialog extends StatefulWidget {
  const _StartDateDialog({required this.initialDate, required this.today});

  final DateTime initialDate;
  final DateTime today;

  @override
  State<_StartDateDialog> createState() => _StartDateDialogState();
}

class _StartDateDialogState extends State<_StartDateDialog> {
  late DateTime _visibleMonth;
  late DateTime _selected;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialDate.isBefore(widget.today)
        ? widget.today
        : widget.initialDate;
    _selected = DateTime(initial.year, initial.month, initial.day);
    _visibleMonth = DateTime(initial.year, initial.month, 1);
  }

  void _shiftMonth(int delta) {
    setState(() {
      _visibleMonth = DateTime(
        _visibleMonth.year,
        _visibleMonth.month + delta,
        1,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstMonth = DateTime(widget.today.year, widget.today.month, 1);
    final lastMonth = DateTime(widget.today.year + 2, widget.today.month, 1);
    final canGoPrev = _visibleMonth.isAfter(firstMonth);
    final canGoNext = _visibleMonth.isBefore(lastMonth);
    final daysInMonth = DateTime(
      _visibleMonth.year,
      _visibleMonth.month + 1,
      0,
    ).day;
    final leading = _visibleMonth.weekday - 1;
    final cells = <DateTime?>[
      for (var i = 0; i < leading; i++) null,
      for (var day = 1; day <= daysInMonth; day++)
        DateTime(_visibleMonth.year, _visibleMonth.month, day),
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }

    return Dialog(
      backgroundColor: kSurface,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                CircleIconButton(
                  icon: LucideIcons.chevronLeft,
                  tooltip: 'Mois précédent',
                  size: 34,
                  iconSize: 16,
                  background: kSurfaceVariant,
                  foreground: canGoPrev
                      ? kInk
                      : kSageMuted.withValues(alpha: 0.35),
                  onPressed: canGoPrev ? () => _shiftMonth(-1) : null,
                ),
                Expanded(
                  child: Text(
                    '${_monthNames[_visibleMonth.month - 1]} '
                    '${_visibleMonth.year}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                      color: kInk,
                    ),
                  ),
                ),
                CircleIconButton(
                  icon: LucideIcons.chevronRight,
                  tooltip: 'Mois suivant',
                  size: 34,
                  iconSize: 16,
                  background: kSurfaceVariant,
                  foreground: canGoNext
                      ? kInk
                      : kSageMuted.withValues(alpha: 0.35),
                  onPressed: canGoNext ? () => _shiftMonth(1) : null,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                for (final label in const ['L', 'M', 'M', 'J', 'V', 'S', 'D'])
                  Expanded(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                        color: kSageMuted,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            for (var row = 0; row < cells.length ~/ 7; row++)
              Row(
                children: [
                  for (var col = 0; col < 7; col++)
                    Expanded(
                      child: _DayCell(
                        date: cells[row * 7 + col],
                        today: widget.today,
                        selected:
                            cells[row * 7 + col] != null &&
                            _sameDay(cells[row * 7 + col]!, _selected),
                        onTap: cells[row * 7 + col] == null
                            ? null
                            : () => setState(
                                () => _selected = cells[row * 7 + col]!,
                              ),
                      ),
                    ),
                ],
              ),
            const SizedBox(height: 10),
            Row(
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    foregroundColor: kSageMuted,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text(
                    'Annuler',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 40,
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(_selected),
                    style: FilledButton.styleFrom(
                      backgroundColor: kForest,
                      foregroundColor: kSurface,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    child: const Text('Choisir'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.date,
    required this.today,
    required this.selected,
    required this.onTap,
  });

  final DateTime? date;
  final DateTime today;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final day = date;
    if (day == null) return const SizedBox(height: 38);

    final isDisabled = day.isBefore(today);
    final isToday = _sameDay(day, today);

    return SizedBox(
      height: 38,
      child: Center(
        child: SizedBox(
          width: 32,
          height: 32,
          child: Material(
            color: selected ? kForest : Colors.transparent,
            shape: CircleBorder(
              side: isToday && !selected
                  ? const BorderSide(color: kSagePrimary, width: 1.4)
                  : BorderSide.none,
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: isDisabled ? null : onTap,
              child: Center(
                child: Text(
                  '${day.day}',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: selected || isToday
                        ? FontWeight.w800
                        : FontWeight.w600,
                    color: selected
                        ? kSurface
                        : isDisabled
                        ? kSageMuted.withValues(alpha: 0.35)
                        : kInk,
                  ),
                ),
              ),
            ),
          ),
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

class _Caption extends StatelessWidget {
  const _Caption(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        height: 1.4,
        color: kSageMuted,
      ),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  const _InfoBanner({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 1),
          child: Icon(LucideIcons.info, size: 13, color: kSageMuted),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              height: 1.4,
              color: kSageMuted,
            ),
          ),
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.hint,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final String hint;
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
              decoration: InputDecoration(
                isCollapsed: true,
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: hint,
                hintStyle: const TextStyle(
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

class _AppTextField extends StatelessWidget {
  const _AppTextField({
    required this.controller,
    required this.hint,
    this.onChanged,
    this.maxLines = 1,
    this.textInputAction,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final int maxLines;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    final multiline = maxLines > 1;
    return TextField(
      controller: controller,
      onChanged: onChanged,
      maxLines: maxLines,
      textInputAction: textInputAction,
      cursorColor: kForest,
      textAlignVertical: multiline
          ? TextAlignVertical.top
          : TextAlignVertical.center,
      style: const TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: kInk,
      ),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: kSurfaceVariant,
        hintText: hint,
        hintStyle: const TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
          color: kSageMuted,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: kHairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: kHairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: kSagePrimary, width: 1.4),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Utilitaires
// ─────────────────────────────────────────────────────────────
const _weekdayNames = [
  'lundi',
  'mardi',
  'mercredi',
  'jeudi',
  'vendredi',
  'samedi',
  'dimanche',
];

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

String _longDate(DateTime date) =>
    '${_weekdayNames[date.weekday - 1]} ${date.day} '
    '${_monthNames[date.month - 1]} ${date.year}';

String _shortDate(DateTime date) =>
    '${date.day} ${_monthShort[date.month - 1]}';

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

IconData _formIcon(MedicationForm? form) {
  return switch (form) {
    MedicationForm.tablet => LucideIcons.tablets,
    MedicationForm.capsule || MedicationForm.suppository => LucideIcons.pill,
    MedicationForm.liquid || MedicationForm.syrup => LucideIcons.droplet,
    MedicationForm.injection => LucideIcons.syringe,
    MedicationForm.patch => LucideIcons.bandage,
    MedicationForm.inhaler => LucideIcons.wind,
    MedicationForm.other || null => LucideIcons.pill,
  };
}
