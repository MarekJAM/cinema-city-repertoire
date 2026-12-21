import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

class PosterHero extends StatelessWidget {
  const PosterHero({super.key, required this.tag, required this.child});

  static ui.FragmentProgram? _program;

  static Future<void> preload() async {
    if (!ui.ImageFilter.isShaderFilterSupported) return;
    try {
      _program = await ui.FragmentProgram.fromAsset('shaders/poster.frag');
    } catch (error) {
      debugPrint('Poster shader unavailable: $error');
    }
  }

  final String? tag;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (tag == null || MediaQuery.disableAnimationsOf(context)) return child;
    return Hero(
      tag: ('poster', tag),
      flightShuttleBuilder: (_, animation, direction, from, to) {
        final details = direction == HeroFlightDirection.push ? to : from;
        return _PosterFlight(
          animation: animation,
          child: (details.widget as Hero).child,
        );
      },
      child: child,
    );
  }
}

class _PosterFlight extends StatefulWidget {
  const _PosterFlight({required this.animation, required this.child});
  final Animation<double> animation;
  final Widget child;

  @override
  State<_PosterFlight> createState() => _PosterFlightState();
}

class _PosterFlightState extends State<_PosterFlight> {
  // ImageFiltered compares filters by shader identity. Alternate instances
  // so each new progress value invalidates the previous filter.
  final _shaders = [
    if (PosterHero._program case final program?)
      for (var i = 0; i < 2; i++) program.fragmentShader(),
  ];
  int _frame = 0;

  @override
  void dispose() {
    for (final shader in _shaders) {
      shader.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.animation,
      child: widget.child,
      builder: (_, child) {
        final t = widget.animation.value;
        final shader = _shaders.isEmpty ? null : _shaders[_frame++ % 2];
        return ClipRRect(
          borderRadius: BorderRadius.circular(5 * (1 - t)),
          child: shader == null
              ? child
              : ImageFiltered(
                  imageFilter: ui.ImageFilter.shader(
                    shader..setFloat(2, t),
                    filterQuality: FilterQuality.low,
                  ),
                  child: child!,
                ),
        );
      },
    );
  }
}
