import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/services/notification_service.dart';
import 'package:medyla/core/services/onboarding_store.dart';
import 'package:medyla/presentation/widgets/common/circle_icon_button.dart';
import 'package:medyla/presentation/widgets/common/progress_ring.dart';

/// Onboarding (U8) : carrousel de 3 slides de bienvenue puis priming des
/// notifications avec demande réelle d'autorisation système.
class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({
    super.key,
    this.notificationService,
    this.onboardingStore,
  });

  /// Service de notifications injectable (tests) ; réel par défaut.
  final NotificationService? notificationService;

  /// Store du drapeau « onboarding vu » (tests) ; réel par défaut.
  final OnboardingStore? onboardingStore;

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  static const int _slideCount = 3;

  late final NotificationService _notifications;
  late final OnboardingStore _store;
  late final PageController _pageController;
  int _index = 0;
  bool _requesting = false;

  @override
  void initState() {
    super.initState();
    _notifications = widget.notificationService ?? NotificationService();
    _store = widget.onboardingStore ?? OnboardingStore();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goHome() => context.go('/today');

  /// Marque l'onboarding comme vu puis retourne à l'accueil.
  Future<void> _finish() async {
    try {
      await _store.markSeen();
    } on Object catch (_) {
      // Ne jamais bloquer la sortie de l'onboarding.
    }
    if (!mounted) return;
    _goHome();
  }

  void _back() {
    if (_index > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
      return;
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/today');
    }
  }

  void _next() {
    if (_index >= _slideCount) return;
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _requestNotifications() async {
    if (_requesting) return;
    setState(() => _requesting = true);
    final granted = await _notifications.requestPermission();
    if (!mounted) return;
    setState(() => _requesting = false);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(notificationPermissionSnackBar(granted));
    await _finish();
  }

  @override
  Widget build(BuildContext context) {
    final onSlides = _index < _slideCount;
    // Masqué sur la 1re slide quand l'onboarding est la route racine
    // (premier lancement) ; visible dès la slide 1 s'il est poussé (profil).
    final canGoBack = _index > 0 || context.canPop();

    return Scaffold(
      backgroundColor: kSurfaceCream,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 16, 0),
              child: SizedBox(
                height: 44,
                child: Row(
                  children: [
                    if (canGoBack)
                      CircleIconButton(
                        icon: LucideIcons.chevronLeft,
                        tooltip: 'Retour',
                        background: kSurface,
                        foreground: kInk,
                        onPressed: _back,
                      ),
                    const Spacer(),
                    if (onSlides)
                      TextButton(
                        onPressed: _finish,
                        style: TextButton.styleFrom(
                          foregroundColor: kSageMuted,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          minimumSize: const Size(0, 44),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Passer',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: onSlides
                    ? const PageScrollPhysics()
                    : const NeverScrollableScrollPhysics(),
                onPageChanged: (index) => setState(() => _index = index),
                children: [
                  _WelcomeSlide(
                    illustration: const _AdherenceIllustration(),
                    title: 'Vos traitements, au quotidien',
                    subtitle:
                        'Suivez vos prises en un geste et gardez une vue '
                        'claire sur votre observance.',
                  ),
                  _WelcomeSlide(
                    illustration: const _ReminderIllustration(),
                    title: 'Des rappels au bon moment',
                    subtitle:
                        'Recevez une notification à chaque prise et ne '
                        'perdez plus le fil de votre traitement.',
                  ),
                  _WelcomeSlide(
                    illustration: const _StockIllustration(),
                    title: 'Votre stock sous contrôle',
                    subtitle:
                        'Anticipez les renouvellements et évitez les ruptures '
                        'avant qu\'il ne soit trop tard.',
                  ),
                  NotificationPrimingView(
                    requesting: _requesting,
                    onEnable: _requestNotifications,
                    onLater: _finish,
                  ),
                ],
              ),
            ),
            // Pied de page unique et fixe : il ne glisse pas avec les slides.
            if (onSlides)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _PageDots(count: _slideCount, index: _index),
                    const SizedBox(height: 16),
                    _PrimaryButton(
                      onPressed: _next,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _index == _slideCount - 1 ? 'Continuer' : 'Suivant',
                          ),
                          const SizedBox(width: 8),
                          const Icon(LucideIcons.arrowRight, size: 17),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Slides de bienvenue
// ─────────────────────────────────────────────────────────────
class _WelcomeSlide extends StatelessWidget {
  const _WelcomeSlide({
    required this.illustration,
    required this.title,
    required this.subtitle,
  });

  final Widget illustration;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(
                width: 300,
                height: 300,
                child: illustration,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
              height: 1.15,
              color: kInk,
            ),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                height: 1.5,
                color: kSageMuted,
              ),
            ),
          ),
          const SizedBox(height: 18),
        ],
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: 'Page ${index + 1} sur $count',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < count; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              width: i == index ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == index ? kForest : kHairline,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.onPressed, required this.child});

  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: kForest,
          foregroundColor: kSurface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.1,
          ),
        ),
        child: child,
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Illustrations dessinées en Flutter
// ─────────────────────────────────────────────────────────────
class _AdherenceIllustration extends StatelessWidget {
  const _AdherenceIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 300,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 44,
            top: 2,
            child: Container(
              width: 212,
              height: 212,
              decoration: const BoxDecoration(
                color: kMintSurface,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 58,
            top: 16,
            child: ProgressRing(
              value: 0.82,
              size: 184,
              strokeWidth: 14,
              color: kSagePrimary,
              trackColor: kSurface,
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '82 %',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.6,
                      color: kInk,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Observance',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: kSageMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 96,
            top: 210,
            child: _FloatingCard(
              width: 180,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      color: kMintSurface,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      LucideIcons.check,
                      size: 17,
                      color: kForest,
                    ),
                  ),
                  const SizedBox(width: 9),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Prise du matin',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: kInk,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Doliprane · 08:00',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: kSageMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReminderIllustration extends StatelessWidget {
  const _ReminderIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 300,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 50,
            top: 10,
            child: Container(
              width: 200,
              height: 200,
              decoration: const BoxDecoration(
                color: kMintSurface,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 82,
            top: 42,
            child: Container(
              width: 136,
              height: 136,
              decoration: BoxDecoration(
                color: kSurface,
                shape: BoxShape.circle,
                border: Border.all(color: kHairline),
                boxShadow: [
                  BoxShadow(
                    color: kForest.withValues(alpha: 0.08),
                    blurRadius: 22,
                    offset: const Offset(0, 9),
                  ),
                ],
              ),
              child: const Icon(LucideIcons.bell, size: 56, color: kForest),
            ),
          ),
          Positioned(
            left: 86,
            top: 202,
            child: _FloatingCard(
              width: 166,
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: kMintSurface,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      LucideIcons.clock,
                      size: 18,
                      color: kForest,
                    ),
                  ),
                  const SizedBox(width: 9),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '08:00',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                            color: kInk,
                          ),
                        ),
                        SizedBox(height: 1),
                        Text(
                          'Rappel quotidien',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                            color: kSageMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StockIllustration extends StatelessWidget {
  const _StockIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 300,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 38,
            top: 6,
            child: Container(
              width: 224,
              height: 224,
              decoration: const BoxDecoration(
                color: kMintSurface,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: 34,
            top: 46,
            child: Column(
              children: [
                Container(
                  width: 34,
                  height: 16,
                  decoration: BoxDecoration(
                    color: kSagePrimary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: 76,
                  height: 126,
                  decoration: BoxDecoration(
                    color: kSurface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: kHairline),
                    boxShadow: [
                      BoxShadow(
                        color: kForest.withValues(alpha: 0.07),
                        blurRadius: 18,
                        offset: const Offset(0, 7),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: 50,
                      height: 38,
                      decoration: BoxDecoration(
                        color: kMintSurface,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(
                        LucideIcons.pill,
                        size: 22,
                        color: kForest,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 116,
            top: 78,
            child: _FloatingCard(
              width: 152,
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'STOCK',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                      color: kSageMuted,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '18',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.6,
                          color: kInk,
                        ),
                      ),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          'restants',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: kSageMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: const SizedBox(
                      height: 7,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 65,
                            child: ColoredBox(color: kSagePrimary),
                          ),
                          Expanded(
                            flex: 35,
                            child: ColoredBox(color: kHairline),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  const Text(
                    'Renouveler dans 12 j',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: kSageMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingCard extends StatelessWidget {
  const _FloatingCard({
    required this.width,
    required this.child,
    this.padding = const EdgeInsets.all(10),
  });

  final double width;
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: padding,
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kHairline),
        boxShadow: [
          BoxShadow(
            color: kForest.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Écran de priming des notifications (page 4 / écran poussé)
// ─────────────────────────────────────────────────────────────
class NotificationPrimingView extends StatelessWidget {
  const NotificationPrimingView({
    required this.onEnable,
    required this.onLater,
    this.requesting = false,
    super.key,
  });

  final VoidCallback onEnable;
  final VoidCallback onLater;
  final bool requesting;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 14),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 22),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  const SizedBox(height: 6),
                  const _PrimingIcon(),
                  const SizedBox(height: 20),
                  const Text(
                    'Activer les rappels ?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.6,
                      height: 1.15,
                      color: kInk,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: const Text(
                      'Pour ne manquer aucune prise, MEDYLA peut vous prévenir '
                      'au bon moment.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                        color: kSageMuted,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  const _UsagePanel(),
                  const Spacer(),
                  const SizedBox(height: 22),
                  _PrimaryButton(
                    onPressed: onEnable,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (requesting)
                          const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: kSurface,
                            ),
                          )
                        else
                          const Icon(LucideIcons.bell, size: 17),
                        const SizedBox(width: 8),
                        const Flexible(
                          child: Text(
                            'Activer les notifications',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: 44,
                    child: TextButton(
                      onPressed: onLater,
                      style: TextButton.styleFrom(
                        foregroundColor: kInk,
                        minimumSize: const Size(0, 44),
                      ),
                      child: const Text(
                        'Plus tard',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: kSageMuted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _PrimingIcon extends StatelessWidget {
  const _PrimingIcon();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 88,
      height: 88,
      decoration: const BoxDecoration(
        color: kMintSurface,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: kSurface,
            shape: BoxShape.circle,
            border: Border.all(color: kHairline),
            boxShadow: [
              BoxShadow(
                color: kForest.withValues(alpha: 0.08),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Icon(LucideIcons.bell, size: 26, color: kForest),
        ),
      ),
    );
  }
}

class _UsagePanel extends StatelessWidget {
  const _UsagePanel();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
      child: const Column(
        children: [
          _UsageRow(
            icon: LucideIcons.bell,
            title: 'Rappels de prise',
            subtitle: 'Une notification à l\'heure prévue',
          ),
          _UsageDivider(),
          _UsageRow(
            icon: LucideIcons.package,
            title: 'Alertes de stock',
            subtitle: 'Quand il reste peu de comprimés',
          ),
          _UsageDivider(),
          _UsageRow(
            icon: LucideIcons.shieldCheck,
            title: 'Vie privée',
            subtitle: 'Données conservées sur cet appareil',
          ),
        ],
      ),
    );
  }
}

class _UsageRow extends StatelessWidget {
  const _UsageRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: kMintSurface,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 16, color: kForest),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.1,
                    color: kInk,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    height: 1.35,
                    color: kSageMuted,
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

class _UsageDivider extends StatelessWidget {
  const _UsageDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 1,
      color: kHairline,
      indent: 14,
      endIndent: 14,
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Confirmation partagée
// ─────────────────────────────────────────────────────────────
/// Snackbar affichée après la demande d'autorisation des notifications.
SnackBar notificationPermissionSnackBar(bool granted) {
  return SnackBar(
    content: Text(
      granted ? 'Rappels activés' : 'Notifications non activées',
    ),
    behavior: SnackBarBehavior.floating,
    backgroundColor: granted ? kForest : kInk,
    elevation: 0,
    duration: const Duration(milliseconds: 1800),
    margin: const EdgeInsets.fromLTRB(20, 0, 20, 92),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  );
}
