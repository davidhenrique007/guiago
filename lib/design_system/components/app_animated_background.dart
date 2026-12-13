import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../app/theme/app_palette.dart';

/// The animated technological background of GuiaGo: luminous blue and
/// green waves, two soft lights and discreet particles.
///
/// Only this layer moves. The [child] (cards, texts, buttons, forms,
/// lists) is laid over it and is never rebuilt or moved by the
/// animation: one [AnimationController] repaints one [CustomPainter]
/// inside a [RepaintBoundary], and the widget tree does not rebuild.
///
/// The animation stops by itself when
/// - the system asks for reduced motion (a still frame is painted),
/// - the app goes to the background (and resumes when it returns),
/// - the route holding it is hidden (`TickerMode`).
class AppAnimatedBackground extends StatefulWidget {
  const AppAnimatedBackground({
    required this.child,
    this.animate = true,
    super.key,
  });

  final Widget child;

  /// `false` paints a still frame (screens that must not move at all).
  final bool animate;

  /// One full loop. Every motion is a whole number of cycles per loop,
  /// so the loop has no visible jump.
  static const Duration loop = Duration(seconds: 48);

  /// The frame painted when the animation is off.
  static const double stillProgress = 0.3;

  @override
  State<AppAnimatedBackground> createState() => _AppAnimatedBackgroundState();
}

class _AppAnimatedBackgroundState extends State<AppAnimatedBackground>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppAnimatedBackground.loop,
    value: AppAnimatedBackground.stillProgress,
  );

  bool _appActive = true;
  bool _reducedMotion = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reducedMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _sync();
  }

  @override
  void didUpdateWidget(AppAnimatedBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _appActive = state == AppLifecycleState.resumed;
    _sync();
  }

  void _sync() {
    final bool shouldRun = widget.animate && !_reducedMotion && _appActive;
    if (shouldRun) {
      if (!_controller.isAnimating) _controller.repeat();
    } else if (_controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        RepaintBoundary(
          child: CustomPaint(
            painter: AppBackgroundPainter(
              animation: _controller,
              palette: AppPalette.current,
            ),
            size: Size.infinite,
          ),
        ),
        widget.child,
      ],
    );
  }
}

/// Paints the background for the current value of [animation]
/// (0..1 = one loop). Public so it can be tested without a widget tree.
class AppBackgroundPainter extends CustomPainter {
  AppBackgroundPainter({required this.animation, required this.palette})
      : super(repaint: animation);

  final Animation<double> animation;
  final AppPalette palette;

  static const Color _blue = Color(0xFF168CFF);
  static const Color _green = Color(0xFF16D6A0);

  static const int _particleCount = 26;

  /// Particles are generated once, from a fixed seed: the same night
  /// sky on every start.
  static final List<_Particle> _particles = _makeParticles();

  static List<_Particle> _makeParticles() {
    final math.Random random = math.Random(7);
    return List<_Particle>.generate(
      _particleCount,
      (int i) => _Particle(
        x: random.nextDouble(),
        y: random.nextDouble(),
        radius: 0.7 + random.nextDouble() * 1.1,
        rise: 1 + random.nextInt(2),
        twinkle: 2 + random.nextInt(3),
        phase: random.nextDouble(),
        green: random.nextBool(),
      ),
    );
  }

  /// The light theme keeps the effect, much quieter.
  double get _intensity => palette.brightness == Brightness.dark ? 1 : 0.32;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final double t = animation.value;
    final Rect rect = Offset.zero & size;

    _paintBase(canvas, rect);
    _paintLights(canvas, size, t);
    _paintWaves(canvas, size, t);
    if (palette.brightness == Brightness.dark) {
      _paintParticles(canvas, size, t);
    }
  }

  void _paintBase(Canvas canvas, Rect rect) {
    final Paint paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[
          palette.backgroundVoid,
          palette.background,
          Color.lerp(palette.background, palette.backgroundVoid, 0.6)!,
        ],
        stops: const <double>[0, 0.55, 1],
      ).createShader(rect);
    canvas.drawRect(rect, paint);
  }

  void _paintLights(Canvas canvas, Size size, double t) {
    final double radius = size.longestSide * 0.55;
    _light(
      canvas,
      Offset(
        size.width * (0.1 + 0.18 * math.sin(2 * math.pi * t)),
        size.height * (0.12 + 0.08 * math.cos(2 * math.pi * t)),
      ),
      radius,
      _blue,
      0.2 * _intensity,
    );
    _light(
      canvas,
      Offset(
        size.width * (0.9 - 0.18 * math.sin(2 * math.pi * t)),
        size.height * (0.88 - 0.08 * math.cos(2 * math.pi * t)),
      ),
      radius,
      _green,
      0.16 * _intensity,
    );
  }

  void _light(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    double alpha,
  ) {
    final Paint paint = Paint()
      ..shader = RadialGradient(
        colors: <Color>[
          color.withValues(alpha: alpha),
          const Color(0x00000000),
        ],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  void _paintWaves(Canvas canvas, Size size, double t) {
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-0.3);
    canvas.translate(-size.width / 2, -size.height / 2);

    // Wider than the screen: the rotation would show the edges.
    final double left = -size.width * 0.3;
    final double width = size.width * 1.6;

    final double h = size.height;
    _wave(canvas, left, width, h * 0.22, h * 0.05, 1, t, _blue, 0.7);
    _wave(canvas, left, width, h * 0.52, h * 0.07, 2, -t, _green, 0.6);
    _wave(canvas, left, width, h * 0.8, h * 0.045, 1, 2 * t, _blue, 0.4);
    canvas.restore();
  }

  void _wave(
    Canvas canvas,
    double left,
    double width,
    double baseY,
    double amplitude,
    int cycles,
    double phase,
    Color color,
    double alpha,
  ) {
    const int segments = 48;
    final Path path = Path();
    for (int i = 0; i <= segments; i++) {
      final double u = i / segments;
      final double x = left + width * u;
      final double y =
          baseY + amplitude * math.sin(2 * math.pi * (u * cycles + phase));
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    final Rect bounds = Rect.fromLTWH(
      left,
      baseY - amplitude,
      width,
      2 * amplitude + 1,
    );
    final Shader shader = LinearGradient(
      colors: <Color>[
        color.withValues(alpha: 0),
        color.withValues(alpha: alpha * _intensity),
        Color.lerp(color, _green, 0.5)!
            .withValues(alpha: alpha * _intensity * 0.8),
        color.withValues(alpha: 0),
      ],
      stops: const <double>[0, 0.3, 0.7, 1],
    ).createShader(bounds);

    // A wide faint stroke under a thin bright one: a glow without the
    // cost of a blur filter.
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..shader = shader
        ..color = const Color(0x22FFFFFF),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..shader = shader,
    );
  }

  void _paintParticles(Canvas canvas, Size size, double t) {
    final Paint paint = Paint();
    for (final _Particle p in _particles) {
      final double y = ((p.y - t * p.rise) % 1 + 1) % 1;
      final double x = p.x + 0.015 * math.sin(2 * math.pi * (t * 2 + p.phase));
      final double glow =
          0.5 + 0.5 * math.sin(2 * math.pi * (t * p.twinkle + p.phase));
      paint.color = (p.green ? _green : const Color(0xFFB9EAFF))
          .withValues(alpha: 0.12 + 0.38 * glow);
      canvas.drawCircle(
        Offset(x * size.width, y * size.height),
        p.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(AppBackgroundPainter oldDelegate) =>
      oldDelegate.palette != palette || oldDelegate.animation != animation;
}

class _Particle {
  const _Particle({
    required this.x,
    required this.y,
    required this.radius,
    required this.rise,
    required this.twinkle,
    required this.phase,
    required this.green,
  });

  final double x;
  final double y;
  final double radius;

  /// Whole screen heights climbed per loop (keeps the loop seamless).
  final int rise;
  final int twinkle;
  final double phase;
  final bool green;
}
