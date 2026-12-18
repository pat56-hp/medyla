import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/services/notification_service.dart';
import 'package:medyla/presentation/screens/onboarding/onboarding_flow.dart';
import 'package:medyla/presentation/widgets/common/circle_icon_button.dart';

/// Écran poussé `/notifications` : priming des rappels accessible depuis la
/// cloche de l'accueil. Réutilise [NotificationPrimingView].
class NotificationPrimingScreen extends StatefulWidget {
  const NotificationPrimingScreen({super.key, this.notificationService});

  /// Service de notifications injectable (tests) ; réel par défaut.
  final NotificationService? notificationService;

  @override
  State<NotificationPrimingScreen> createState() =>
      _NotificationPrimingScreenState();
}

class _NotificationPrimingScreenState extends State<NotificationPrimingScreen> {
  late final NotificationService _notifications;
  bool _requesting = false;

  @override
  void initState() {
    super.initState();
    _notifications = widget.notificationService ?? NotificationService();
  }

  void _close() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/today');
    }
  }

  Future<void> _enable() async {
    if (_requesting) return;
    setState(() => _requesting = true);
    final granted = await _notifications.requestPermission();
    if (!mounted) return;
    setState(() => _requesting = false);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(notificationPermissionSnackBar(granted));
    _close();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSurfaceCream,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: SizedBox(
                height: 44,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: CircleIconButton(
                    icon: LucideIcons.chevronLeft,
                    tooltip: 'Retour',
                    background: kSurface,
                    foreground: kInk,
                    onPressed: _close,
                  ),
                ),
              ),
            ),
            Expanded(
              child: NotificationPrimingView(
                requesting: _requesting,
                onEnable: _enable,
                onLater: _close,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
