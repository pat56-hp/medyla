import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/presentation/widgets/common/circle_icon_button.dart';

/// Écran profil (U5) : identité, suivi, réglages, données et aide.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifications = true;
  bool _sounds = true;

  void _soon() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Bientôt disponible'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: kInk,
        elevation: 0,
        duration: const Duration(milliseconds: 1400),
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 100),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 116),
        children: [
          Text(
            'Profil',
            style: theme.textTheme.headlineLarge?.copyWith(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              letterSpacing: -1.0,
              color: kInk,
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            'Compte et préférences',
            style: TextStyle(fontSize: 12, color: kSageMuted),
          ),
          const SizedBox(height: 18),
          _IdentityCard(onEdit: _soon),
          const SizedBox(height: 24),
          const _SectionLabel('Mon suivi'),
          const SizedBox(height: 9),
          _Group(
            children: [
              _MenuRow(
                icon: LucideIcons.userRound,
                label: 'Informations personnelles',
                onTap: _soon,
              ),
              _MenuRow(
                icon: LucideIcons.stethoscope,
                label: 'Mes médecins',
                value: '2',
                onTap: _soon,
              ),
              _MenuRow(
                icon: LucideIcons.fileText,
                label: 'Ordonnances',
                value: '3 actives',
                onTap: _soon,
              ),
            ],
          ),
          const SizedBox(height: 22),
          const _SectionLabel('Réglages'),
          const SizedBox(height: 9),
          _Group(
            children: [
              _SwitchRow(
                icon: LucideIcons.bell,
                label: 'Notifications',
                value: _notifications,
                onChanged: (value) => setState(() => _notifications = value),
              ),
              _SwitchRow(
                icon: LucideIcons.volume2,
                label: 'Sons et vibrations',
                value: _sounds,
                onChanged: (value) => setState(() => _sounds = value),
              ),
              _MenuRow(
                icon: LucideIcons.alarmClock,
                label: 'Rappels anticipés',
                value: '30 min',
                onTap: _soon,
              ),
              _MenuRow(
                icon: LucideIcons.moon,
                label: 'Apparence',
                value: 'Système',
                onTap: _soon,
              ),
            ],
          ),
          const SizedBox(height: 22),
          const _SectionLabel('Données et confidentialité'),
          const SizedBox(height: 9),
          _Group(
            children: [
              _MenuRow(
                icon: LucideIcons.fileDown,
                label: 'Exporter mes données',
                value: 'Chiffré',
                onTap: _soon,
              ),
              _MenuRow(
                icon: LucideIcons.fileUp,
                label: 'Importer une sauvegarde',
                onTap: _soon,
              ),
              _MenuRow(
                icon: LucideIcons.shieldCheck,
                label: 'Consentement RGPD',
                value: 'Signé',
                onTap: _soon,
              ),
            ],
          ),
          const SizedBox(height: 22),
          const _SectionLabel('Aide'),
          const SizedBox(height: 9),
          _Group(
            children: [
              _MenuRow(
                icon: LucideIcons.sparkles,
                label: 'Revoir l\'introduction',
                onTap: () => context.push('/onboarding'),
              ),
              _MenuRow(
                icon: LucideIcons.lifeBuoy,
                label: 'Aide et support',
                onTap: _soon,
              ),
              _MenuRow(
                icon: LucideIcons.info,
                label: 'À propos',
                value: 'Version 1.0.0',
                onTap: _soon,
              ),
            ],
          ),
          const SizedBox(height: 18),
          _DangerRow(onTap: _soon),
          const SizedBox(height: 22),
          const Center(
            child: Text(
              'MEDYLA · Données stockées sur cet appareil',
              style: TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.2,
                color: kSageMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Identité
// ─────────────────────────────────────────────────────────────
class _IdentityCard extends StatelessWidget {
  const _IdentityCard({required this.onEdit});

  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: kHairline),
        boxShadow: [
          BoxShadow(
            color: kForest.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: kMintSurface,
                  shape: BoxShape.circle,
                  border: Border.all(color: kSurface, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: kSagePrimary.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Text(
                  'CM',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    color: kForest,
                  ),
                ),
              ),
              const SizedBox(width: 13),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Camille Martin',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: kInk,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'camille.martin@mail.fr',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: kSageMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              CircleIconButton(
                icon: LucideIcons.pencil,
                size: 34,
                iconSize: 15,
                tooltip: 'Modifier le profil',
                background: kSurfaceVariant,
                foreground: kInk,
                onPressed: onEdit,
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: kHairline),
          const SizedBox(height: 14),
          const Row(
            children: [
              Expanded(
                child: _IdentityStat(value: '86 %', label: 'Observance'),
              ),
              _IdentityDivider(),
              Expanded(
                child: _IdentityStat(value: '12 j', label: 'Série'),
              ),
              _IdentityDivider(),
              Expanded(
                child: _IdentityStat(value: '3', label: 'Actifs'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IdentityStat extends StatelessWidget {
  const _IdentityStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.4,
            color: kInk,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 8.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: kSageMuted,
          ),
        ),
      ],
    );
  }
}

class _IdentityDivider extends StatelessWidget {
  const _IdentityDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 28, color: kHairline);
  }
}

// ─────────────────────────────────────────────────────────────
// Groupes de réglages
// ─────────────────────────────────────────────────────────────
class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kHairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Container(
                height: 1,
                margin: const EdgeInsets.only(left: 58),
                color: kHairline,
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.value,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 11, 12, 11),
          child: Row(
            children: [
              _MenuIcon(icon: icon),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: kInk,
                  ),
                ),
              ),
              if (value != null) ...[
                const SizedBox(width: 8),
                Text(
                  value!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: kSageMuted,
                  ),
                ),
              ],
              const SizedBox(width: 4),
              const Icon(
                LucideIcons.chevronRight,
                size: 15,
                color: kSageMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 8, 4),
      child: Row(
        children: [
          _MenuIcon(icon: icon),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: kInk,
              ),
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: onChanged,
            activeThumbColor: kSurface,
            activeTrackColor: kForest,
            inactiveThumbColor: kSurface,
            inactiveTrackColor: kDosePending.withValues(alpha: 0.6),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ],
      ),
    );
  }
}

class _MenuIcon extends StatelessWidget {
  const _MenuIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: kMintSurface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 16, color: kForest),
    );
  }
}

class _DangerRow extends StatelessWidget {
  const _DangerRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kSurface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 11, 12, 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: kHairline),
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: kDangerSoft,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  LucideIcons.trash2,
                  size: 16,
                  color: kDanger,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Supprimer mes données',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: kDanger,
                  ),
                ),
              ),
              const Icon(
                LucideIcons.chevronRight,
                size: 15,
                color: kDanger,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 2),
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
