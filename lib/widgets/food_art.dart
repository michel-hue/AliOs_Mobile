import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Illustration d'aliment de la maquette : un dégradé à 160° et, au besoin,
/// des disques de couleur posés dessus.
@immutable
class FoodArt {
  const FoodArt(this.from, this.to, [this.blobs = const []]);

  final Color from;
  final Color to;

  /// Du premier plan vers l'arrière-plan, comme les calques CSS.
  final List<FoodBlob> blobs;

  static const tomates = FoodArt(Color(0xFFFFE0D8), Color(0xFFF2A99B), [
    FoodBlob(.26, .62, .18, Color(0xFFE5483B)),
    FoodBlob(.52, .38, .21, Color(0xFFD32F2F)),
    FoodBlob(.76, .66, .19, Color(0xFFEF5B4C)),
  ]);
  static const tomatesGrandFormat =
      FoodArt(Color(0xFFFFE0D8), Color(0xFFF2A99B), [
    FoodBlob(.26, .62, .18, Color(0xFFE5483B)),
    FoodBlob(.52, .38, .21, Color(0xFFD32F2F)),
    FoodBlob(.76, .66, .19, Color(0xFFEF5B4C)),
    FoodBlob(.44, .80, .14, Color(0xFFB71C1C)),
  ]);
  static const laitBulles = FoodArt(Color(0xFFDCEBFA), Color(0xFFA9C9EA), [
    FoodBlob(.30, .58, .17, Color(0xFFFFFFFF)),
    FoodBlob(.56, .44, .19, Color(0xFFF4F7FB)),
    FoodBlob(.74, .70, .15, Color(0xFFFFFFFF)),
  ]);
  static const agrumes = FoodArt(Color(0xFFFFEBC2), Color(0xFFF3C26A), [
    FoodBlob(.24, .66, .17, Color(0xFFFFB02E)),
    FoodBlob(.50, .40, .21, Color(0xFFFF9500)),
    FoodBlob(.76, .64, .19, Color(0xFFFFA41B)),
    FoodBlob(.46, .80, .15, Color(0xFFE57F00)),
  ]);
  static const feuilles = FoodArt(Color(0xFFE4F4D2), Color(0xFF9CCF7C), [
    FoodBlob(.28, .60, .20, Color(0xFF2F8F3A), ellipse: true),
    FoodBlob(.56, .40, .22, Color(0xFF46A94C), ellipse: true),
    FoodBlob(.72, .70, .18, Color(0xFF1F7A2E), ellipse: true),
  ]);

  static const tomatesUni = FoodArt(Color(0xFFEF5B4C), Color(0xFFB71C1C));
  static const lait = FoodArt(Color(0xFFDCEBFA), Color(0xFFA9C9EA));
  static const pain = FoodArt(Color(0xFFD9A066), Color(0xFFB7733A));
  static const painClair = FoodArt(Color(0xFFF7E8D2), Color(0xFFC98A4B));
  static const oranges = FoodArt(Color(0xFFFFB02E), Color(0xFFE57F00));
  static const bananes = FoodArt(Color(0xFFF7D63B), Color(0xFFE5B800));
  static const bananesClair = FoodArt(Color(0xFFFFF6CC), Color(0xFFE5B800));
}

/// Disque d'une [FoodArt]. [cx], [cy] et [radius] sont des fractions, avec la
/// sémantique de `radial-gradient(… at cx cy, color 0 radius, transparent)`.
@immutable
class FoodBlob {
  const FoodBlob(this.cx, this.cy, this.radius, this.color,
      {this.ellipse = false});

  final double cx;
  final double cy;
  final double radius;
  final Color color;
  final bool ellipse;
}

class FoodImage extends StatelessWidget {
  const FoodImage(
    this.art, {
    super.key,
    this.width,
    this.height,
    this.borderRadius = BorderRadius.zero,
  });

  /// Vignette carrée arrondie des listes.
  FoodImage.thumb(this.art, {super.key, double size = 52})
      : width = size,
        height = size,
        borderRadius = BorderRadius.circular(14);

  final FoodArt art;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: borderRadius,
        child: SizedBox(
          width: width,
          height: height,
          child: CustomPaint(painter: _FoodPainter(art)),
        ),
      );
}

class _FoodPainter extends CustomPainter {
  const _FoodPainter(this.art);

  final FoodArt art;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // linear-gradient(160deg, …) : longueur de la ligne de dégradé selon CSS.
    const angle = 160 * math.pi / 180;
    final dir = Offset(math.sin(angle), -math.cos(angle));
    final half = (size.width * dir.dx.abs() + size.height * dir.dy.abs()) / 2;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = ui.Gradient.linear(
          rect.center - dir * half,
          rect.center + dir * half,
          [art.from, art.to],
        ),
    );

    for (final b in art.blobs.reversed) {
      final center = Offset(b.cx * size.width, b.cy * size.height);
      final far = Offset(
        math.max(center.dx, size.width - center.dx),
        math.max(center.dy, size.height - center.dy),
      );
      // « farthest-corner », valeur par défaut de radial-gradient.
      final rx = b.ellipse ? far.dx * math.sqrt2 : far.distance;
      final ry = b.ellipse ? far.dy * math.sqrt2 : far.distance;
      // Bord adouci sur 1 % du rayon, comme entre les deux arrêts CSS.
      final outer = b.radius + .01;
      canvas
        ..save()
        ..translate(center.dx, center.dy)
        ..scale(rx, ry)
        ..drawCircle(
          Offset.zero,
          outer,
          Paint()
            ..shader = ui.Gradient.radial(
              Offset.zero,
              outer,
              [b.color, b.color, b.color.withAlpha(0)],
              [0, b.radius / outer, 1],
            ),
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_FoodPainter old) => old.art != art;
}
