import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

class PosterLight extends StatefulWidget {
  const PosterLight({super.key, required this.image, required this.collapse});
  final ImageProvider image;
  final double collapse;

  @override
  State<PosterLight> createState() => _PosterLightState();
}

class _PosterLightState extends State<PosterLight> {
  static final _programs = (
    ui.FragmentProgram.fromAsset('shaders/ambient.frag'),
    ui.FragmentProgram.fromAsset('shaders/ambient_palette.frag'),
  ).wait;
  late final ui.FragmentProgram _lightProgram;
  late final ui.FragmentProgram _paletteProgram;
  ui.FragmentShader? _shader;
  ImageStream? _stream;
  late final _listener = ImageStreamListener(
    _onImage,
    onError: (_, _) => _stopListening(),
  );

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final (light, palette) = await _programs;
      if (!mounted) return;
      _lightProgram = light;
      _paletteProgram = palette;
      _stream = widget.image.resolve(createLocalImageConfiguration(context));
      _stream!.addListener(_listener);
    } catch (error) {
      debugPrint('Poster lighting unavailable: $error');
    }
  }

  void _stopListening() {
    _stream?.removeListener(_listener);
    _stream = null;
  }

  void _onImage(ImageInfo info, bool synchronous) {
    _stopListening();
    final shader = _lightProgram.fragmentShader();
    try {
      _bindPalette(shader, info.image);
      setState(() => _shader = shader);
    } catch (error) {
      shader.dispose();
      debugPrint('Poster palette unavailable: $error');
    } finally {
      info.dispose();
    }
  }

  // Render the six colors once, keeping the palette on the GPU.
  void _bindPalette(ui.FragmentShader light, ui.Image poster) {
    final sampler = _paletteProgram.fragmentShader();
    ui.Picture? picture;
    ui.Image? palette;
    try {
      sampler.setImageSampler(0, poster);
      final recorder = ui.PictureRecorder();
      Canvas(recorder)
          .drawRect(const Rect.fromLTWH(0, 0, 2, 3), Paint()..shader = sampler);
      picture = recorder.endRecording();
      palette = picture.toImageSync(2, 3);
      light.setImageSampler(0, palette, filterQuality: FilterQuality.low);
    } finally {
      palette?.dispose();
      picture?.dispose();
      sampler.dispose();
    }
  }

  @override
  void dispose() {
    _stopListening();
    _shader?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shader = _shader;
    if (shader == null) return const SizedBox.shrink();
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 1150),
      curve: const Interval(0.32, 1, curve: Curves.easeInOutCubic),
      builder: (_, value, _) {
        if (value == 0 || widget.collapse >= 0.8) {
          return const SizedBox.shrink();
        }
        return RepaintBoundary(
          child: CustomPaint(
            painter: _LightPainter(shader, value, widget.collapse),
          ),
        );
      },
    );
  }
}

class _LightPainter extends CustomPainter {
  const _LightPainter(this.shader, this.reveal, this.collapse);
  final ui.FragmentShader shader;
  final double reveal;
  final double collapse;

  @override
  void paint(Canvas canvas, Size size) {
    shader
      ..setFloat(0, size.width)
      ..setFloat(1, size.height)
      ..setFloat(2, reveal)
      ..setFloat(3, collapse);
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
  }

  @override
  bool shouldRepaint(_LightPainter oldDelegate) =>
      reveal != oldDelegate.reveal ||
      collapse != oldDelegate.collapse ||
      shader != oldDelegate.shader;
}
