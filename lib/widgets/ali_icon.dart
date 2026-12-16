import 'package:flutter/material.dart';

/// Icônes filaires de la maquette, redessinées depuis leurs tracés SVG
/// (grille 24 × 24).
enum AliIcons {
  home,
  box,
  plus,
  chat,
  profile,
  search,
  bookmark,
  bell,
  chevronRight,
  back,
  close,
  clock,
}

class AliIcon extends StatelessWidget {
  const AliIcon(
    this.icon, {
    super.key,
    this.size = 20,
    this.strokeWidth = 1.8,
    required this.color,
  });

  final AliIcons icon;
  final double size;
  final double strokeWidth;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: Size.square(size),
        painter: _AliIconPainter(icon, strokeWidth, color),
      );
}

class _AliIconPainter extends CustomPainter {
  const _AliIconPainter(this.icon, this.strokeWidth, this.color);

  final AliIcons icon;
  final double strokeWidth;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    canvas.drawPath(
      _path(icon),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  static void _line(Path p, List<double> c, {bool close = false}) {
    p.moveTo(c[0], c[1]);
    for (var i = 2; i < c.length; i += 2) {
      p.lineTo(c[i], c[i + 1]);
    }
    if (close) p.close();
  }

  static void _circle(Path p, double cx, double cy, double r) =>
      p.addOval(Rect.fromCircle(center: Offset(cx, cy), radius: r));

  static Path _path(AliIcons icon) {
    final p = Path();
    switch (icon) {
      case AliIcons.home:
        _line(p, [3, 11, 12, 3, 21, 11]);
        _line(p, [5, 9.5, 5, 21, 19, 21, 19, 9.5]);
      case AliIcons.box:
        _line(p, [12, 3, 20, 7.5, 20, 16.5, 12, 21, 4, 16.5, 4, 7.5],
            close: true);
        _line(p, [4, 7.5, 12, 12, 20, 7.5]);
        _line(p, [12, 12, 12, 21]);
      case AliIcons.plus:
        _line(p, [12, 5, 12, 19]);
        _line(p, [5, 12, 19, 12]);
      case AliIcons.chat:
        p.moveTo(21, 12);
        p.relativeArcToPoint(const Offset(-11.6, 7.1),
            radius: const Radius.circular(8));
        p.lineTo(3, 21);
        p.relativeLineTo(1.9, -5.4);
        p.arcToPoint(const Offset(21, 12),
            radius: const Radius.circular(8), largeArc: true);
        p.close();
      case AliIcons.profile:
        _circle(p, 12, 8, 4);
        p.moveTo(4, 21);
        p.relativeCubicTo(0, -4, 3.5, -6, 8, -6);
        p.relativeCubicTo(4.5, 0, 8, 2, 8, 6);
      case AliIcons.search:
        _circle(p, 11, 11, 7);
        _line(p, [21, 21, 16, 16]);
      case AliIcons.bookmark:
        _line(p, [6, 3, 18, 3, 18, 21, 12, 17, 6, 21], close: true);
      case AliIcons.bell:
        p.moveTo(6, 16);
        p.lineTo(6, 11);
        p.arcToPoint(const Offset(18, 11), radius: const Radius.circular(6));
        p.lineTo(18, 16);
        p.lineTo(20, 18);
        p.lineTo(4, 18);
        p.close();
        _line(p, [10, 21, 14, 21]);
      case AliIcons.chevronRight:
        _line(p, [9, 6, 15, 12, 9, 18]);
      case AliIcons.back:
        _line(p, [19, 12, 5, 12]);
        _line(p, [11, 6, 5, 12, 11, 18]);
      case AliIcons.close:
        _line(p, [6, 6, 18, 18]);
        _line(p, [18, 6, 6, 18]);
      case AliIcons.clock:
        _circle(p, 12, 12, 9);
        _line(p, [12, 7, 12, 12, 15, 14]);
    }
    return p;
  }

  @override
  bool shouldRepaint(_AliIconPainter old) =>
      old.icon != icon || old.strokeWidth != strokeWidth || old.color != color;
}
