import 'package:cached_network_image/cached_network_image.dart';
import 'package:cinema_city/UI/widgets/poster_light.dart';
import 'package:cinema_city/UI/widgets/sliver_header.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('only the glow extends behind the pinned status bar', (
    tester,
  ) async {
    const url = 'https://example.invalid/poster.jpg';
    final image = (await tester.runAsync(
      () => createTestImage(width: 20, height: 30),
    ))!;
    final provider = CachedNetworkImageProvider(url);
    imageCache.putIfAbsent(
      provider,
      () => OneFrameImageStreamCompleter(Future.value(ImageInfo(image: image))),
    );
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomScrollView(
            controller: controller,
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: SliverHeader(
                  imageUrl: url,
                  minExtent: 48,
                  maxExtent: 498,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 1200)),
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    final glow = find.byType(PosterLight);
    expect(tester.getTopLeft(glow).dy, 0);
    expect(tester.getSize(glow).height, 498);
    expect(
      tester.getTopLeft(find.byType(CachedNetworkImage)).dy,
      greaterThanOrEqualTo(48),
    );
    expect(tester.getTopLeft(find.byType(IconButton)).dy, 63);
    final poster = find.byType(CachedNetworkImage);
    final center = tester.getCenter(poster);
    final left = tester.getTopLeft(poster).dx;
    controller.jumpTo(225);
    await tester.pump();
    expect(tester.getCenter(poster).dy, closeTo(center.dy - 81, 0.01));
    expect(tester.getTopLeft(poster).dx, greaterThan(left));
    expect(tester.getTopLeft(find.byType(IconButton)).dy, 63);
    final opacity = find.descendant(
      of: find.byType(HeroMode),
      matching: find.byType(Opacity),
    );
    expect(
      tester.widget<Opacity>(opacity.first).opacity,
      inExclusiveRange(0, 1),
    );
    controller.jumpTo(0);
    await tester.pump();
    expect(tester.getCenter(poster), center);
    expect(tester.getTopLeft(poster).dx, left);
    controller.jumpTo(500);
    await tester.pump();
    expect(tester.getSize(glow).height, 48);
    expect(tester.widget<PosterLight>(glow).collapse, 1);
    expect(find.byType(IconButton).hitTestable(), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    await provider.evict();
  });
}
