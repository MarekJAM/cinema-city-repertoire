import 'dart:ui' as ui;

import 'package:cinema_city/UI/widgets/poster_light.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

class _Poster extends ImageProvider<_Poster> {
  _Poster(this.image);
  final ui.Image image;
  @override
  Future<_Poster> obtainKey(ImageConfiguration configuration) async => this;
  @override
  ImageStreamCompleter loadImage(_Poster key, ImageDecoderCallback decode) =>
      OneFrameImageStreamCompleter(Future.value(ImageInfo(image: image)));
}

void main() {
  testWidgets('poster tint fades when the header collapses', (tester) async {
    await tester.runAsync(
      () => Future.wait([
        ui.FragmentProgram.fromAsset('shaders/ambient.frag'),
        ui.FragmentProgram.fromAsset('shaders/ambient_palette.frag'),
      ]),
    );
    final recorder = ui.PictureRecorder();
    ui.Canvas(recorder)
      ..drawColor(const Color(0xffff0000), BlendMode.src)
      ..drawRect(
        const Rect.fromLTWH(8, 0, 8, 16),
        Paint()..color = const Color(0xff0000ff),
      )
      ..drawRect(
        const Rect.fromLTWH(0, 10, 16, 6),
        Paint()..color = const Color(0xff00ff00),
      );
    final image = _Poster(recorder.endRecording().toImageSync(16, 16));
    final key = GlobalKey();
    Future<int> red(double collapse) async {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(),
          child: Center(
            child: RepaintBoundary(
              key: key,
              child: SizedBox(
                width: 80,
                height: 80,
                child: PosterLight(image: image, collapse: collapse),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      return (await tester.runAsync(() async {
        final result = await boundary.toImage();
        final bytes = await result.toByteData();
        result.dispose();
        if (collapse == 0) {
          expect(bytes!.getUint8(79 * 4 + 2), greaterThan(100));
          expect(bytes.getUint8(70 * 80 * 4 + 1), greaterThan(100));
          final center = 40 * 4;
          expect(bytes.getUint8(center), greaterThan(40));
          expect(bytes.getUint8(center + 2), greaterThan(40));
        }
        return bytes!.getUint8(0);
      }))!;
    }

    final full = await red(0);
    expect(full, greaterThan(100));
    expect(await red(0.4), inExclusiveRange(0, full));
    expect(await red(1), 0);
    expect(await red(0), full);
  });
}
