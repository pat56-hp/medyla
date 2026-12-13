import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:medyla/core/constants/colors.dart';
import 'package:medyla/core/theme/app_theme.dart';

/// Image arrondie avec repli (placeholder) si aucune image n'est fournie
/// ou en cas d'erreur de chargement.
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    this.image,
    this.width = 72,
    this.height = 72,
    this.radius = kRadiusMedium,
    this.fit = BoxFit.cover,
  });

  final ImageProvider? image;
  final double width;
  final double height;
  final double radius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child: image == null
            ? _placeholder(LucideIcons.image)
            : Image(
                image: image!,
                width: width,
                height: height,
                fit: fit,
                errorBuilder: (_, __, ___) =>
                    _placeholder(LucideIcons.imageOff),
              ),
      ),
    );
  }

  Widget _placeholder(IconData icon) {
    return Container(
      color: kSagePrimaryLight,
      alignment: Alignment.center,
      child: Icon(icon, size: 22, color: kSagePrimaryDark),
    );
  }
}
