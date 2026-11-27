import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:neighborhood_quest/core/theme/app_theme.dart';

enum MapScene { home, detail, tracking, radius, thumb }

class NeighborhoodMap extends StatelessWidget {
  const NeighborhoodMap({
    super.key,
    required this.scene,
    this.height = 196,
  });

  final MapScene scene;
  final double height;

  @override
  Widget build(BuildContext context) {
    final radius = scene == MapScene.thumb ? 12.0 : 20.0;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(
          painter: _MapPainter(scene),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter(this.scene);

  final MapScene scene;

  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()..color = AppColors.section;
    canvas.drawRect(Offset.zero & size, background);

    if (scene != MapScene.thumb) {
      _blocks(canvas, size);
      _park(canvas, size);
      _roadLabels(canvas, size);
    }

    switch (scene) {
      case MapScene.home:
        _pin(canvas, _at(size, 0.16, 0.72));
        _pin(canvas, _at(size, 0.34, 0.46));
        _pin(canvas, _at(size, 0.78, 0.22));
        _pin(canvas, _at(size, 0.82, 0.62));
        _you(canvas, _at(size, 0.58, 0.42));
      case MapScene.detail:
        _route(canvas, size, endPin: true);
      case MapScene.tracking:
        _route(canvas, size, endPin: false);
        _checkPin(canvas, _at(size, 0.52, 0.34));
        _you(canvas, _at(size, 0.74, 0.48));
        _caption(canvas, '체크인', _at(size, 0.46, 0.46), size: 10);
        _caption(canvas, '출발', _at(size, 0.20, 0.74), size: 10);
      case MapScene.radius:
        _dashedCircle(canvas, _at(size, 0.50, 0.48), size.shortestSide * 0.28);
        _dashedPath(canvas, [
          _at(size, 0.24, 0.62),
          _at(size, 0.40, 0.40),
          _at(size, 0.62, 0.36),
          _at(size, 0.78, 0.58),
        ]);
        _pin(canvas, _at(size, 0.24, 0.62));
        _pin(canvas, _at(size, 0.50, 0.48));
        _pin(canvas, _at(size, 0.78, 0.58));
        _caption(canvas, '중앙공원', _at(size, 0.40, 0.58), size: 11);
      case MapScene.thumb:
        _route(canvas, size, endPin: false, simple: true);
        _you(canvas, _at(size, 0.55, 0.48));
    }
  }

  void _blocks(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;
    const blocks = <List<double>>[
      [0.03, 0.08, 0.30, 0.26],
      [0.40, 0.05, 0.26, 0.20],
      [0.74, 0.10, 0.23, 0.24],
      [0.03, 0.66, 0.28, 0.26],
      [0.72, 0.64, 0.25, 0.28],
    ];
    for (final block in blocks) {
      final rect = Rect.fromLTWH(
        size.width * block[0],
        size.height * block[1],
        size.width * block[2],
        size.height * block[3],
      );
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(6)), paint);
    }
  }

  void _park(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      size.width * 0.32,
      size.height * 0.28,
      size.width * 0.38,
      size.height * 0.42,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, const Radius.circular(18)),
      Paint()..color = AppColors.accentSoft,
    );
    if (scene == MapScene.home || scene == MapScene.detail || scene == MapScene.tracking) {
      _caption(
        canvas,
        '중앙공원',
        Offset(rect.center.dx - 22, rect.center.dy - 6),
        size: 11,
        color: AppColors.secondary,
      );
    }
  }

  void _roadLabels(Canvas canvas, Size size) {
    _caption(canvas, '늘푸른로', _at(size, 0.40, 0.015));
    _caption(canvas, '학교거리', _at(size, 0.74, 0.40));
    _caption(canvas, '늘푸른길', _at(size, 0.02, 0.50));
  }

  void _route(Canvas canvas, Size size, {required bool endPin, bool simple = false}) {
    final start = _at(size, simple ? 0.18 : 0.26, simple ? 0.70 : 0.64);
    final end = _at(size, simple ? 0.82 : 0.74, simple ? 0.34 : 0.40);
    final control = _at(size, 0.48, simple ? 0.28 : 0.30);
    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);
    canvas.drawPath(
      path,
      Paint()
        ..color = AppColors.accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = simple ? 3 : 5
        ..strokeCap = StrokeCap.round,
    );
    _dot(canvas, start, AppColors.text, simple ? 5 : 7);
    if (endPin) {
      _pin(canvas, end);
      _caption(canvas, '출발', Offset(start.dx - 12, start.dy + 12), size: 11);
    }
  }

  void _pin(Canvas canvas, Offset center) {
    canvas.drawCircle(center, 8, Paint()..color = AppColors.accent);
    canvas.drawCircle(center, 3.2, Paint()..color = Colors.white);
  }

  void _checkPin(Canvas canvas, Offset center) {
    _pin(canvas, center);
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(center.dx - 3, center.dy)
      ..lineTo(center.dx - 0.5, center.dy + 2.4)
      ..lineTo(center.dx + 3.2, center.dy - 2.6);
    canvas.drawPath(path, paint);
  }

  void _you(Canvas canvas, Offset center) {
    canvas.drawCircle(
      center,
      14,
      Paint()..color = AppColors.you.withValues(alpha: 0.18),
    );
    canvas.drawCircle(center, 6, Paint()..color = AppColors.you);
    canvas.drawCircle(
      center,
      6,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  void _dot(Canvas canvas, Offset center, Color color, double radius) {
    canvas.drawCircle(center, radius, Paint()..color = color);
  }

  void _dashedCircle(Canvas canvas, Offset center, double radius) {
    final paint = Paint()
      ..color = AppColors.accent
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    const steps = 28;
    for (var i = 0; i < steps; i += 2) {
      final start = (i / steps) * math.pi * 2;
      final sweep = (1 / steps) * math.pi * 2;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        start,
        sweep,
        false,
        paint,
      );
    }
  }

  void _dashedPath(Canvas canvas, List<Offset> points) {
    final paint = Paint()
      ..color = AppColors.accent
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < points.length - 1; i++) {
      final from = points[i];
      final to = points[i + 1];
      final delta = to - from;
      final length = delta.distance;
      final direction = delta / length;
      for (double t = 0; t < length; t += 10) {
        final a = from + direction * t;
        final b = from + direction * math.min(t + 5, length);
        canvas.drawLine(a, b, paint);
      }
    }
  }

  void _caption(
    Canvas canvas,
    String text,
    Offset offset, {
    double size = 11,
    Color color = AppColors.tertiary,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: AppText.family,
          fontSize: size,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, offset);
  }

  Offset _at(Size size, double x, double y) => Offset(size.width * x, size.height * y);

  @override
  bool shouldRepaint(covariant _MapPainter oldDelegate) => oldDelegate.scene != scene;
}

class ScenicThumb extends StatelessWidget {
  const ScenicThumb.park({super.key}) : bag = false;
  const ScenicThumb.bag({super.key}) : bag = true;

  final bool bag;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: CustomPaint(
        painter: bag ? const _BagPainter() : const _ParkPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _ParkPainter extends CustomPainter {
  const _ParkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFD7EBD4), Color(0xFFF7F4EC)],
        ).createShader(rect),
    );
    final path = Path()
      ..moveTo(size.width * 0.15, size.height)
      ..quadraticBezierTo(
        size.width * 0.45,
        size.height * 0.45,
        size.width * 0.7,
        size.height * 0.15,
      )
      ..lineTo(size.width * 0.95, size.height * 0.28)
      ..quadraticBezierTo(
        size.width * 0.55,
        size.height * 0.7,
        size.width * 0.35,
        size.height,
      )
      ..close();
    canvas.drawPath(path, Paint()..color = const Color(0xFFE7E1D2));
    _tree(canvas, Offset(size.width * 0.28, size.height * 0.62), 16);
    _tree(canvas, Offset(size.width * 0.62, size.height * 0.48), 20);
  }

  void _tree(Canvas canvas, Offset base, double scale) {
    canvas.drawCircle(
      Offset(base.dx, base.dy - scale),
      scale * 0.7,
      Paint()..color = const Color(0xFF7DB87A),
    );
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(base.dx, base.dy - scale * 0.2),
        width: scale * 0.18,
        height: scale * 0.7,
      ),
      Paint()..color = const Color(0xFF8A6A45),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BagPainter extends CustomPainter {
  const _BagPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFE7F2EA),
    );
    final bag = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.58),
        width: size.width * 0.42,
        height: size.height * 0.46,
      ),
      const Radius.circular(8),
    );
    canvas.drawRRect(bag, Paint()..color = const Color(0xFF2C3338));
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.36),
        width: size.width * 0.28,
        height: size.height * 0.22,
      ),
      math.pi,
      math.pi,
      false,
      Paint()
        ..color = const Color(0xFF2C3338)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
