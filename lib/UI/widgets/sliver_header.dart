import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../i18n/strings.g.dart';
import 'poster_hero.dart';
import 'poster_light.dart';

class SliverHeader extends SliverPersistentHeaderDelegate {
  static const _posterFade = Interval(0.24, 0.8, curve: Curves.easeInOut);
  static const _statusBarShade = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Colors.black54, Colors.black45, Colors.transparent],
      stops: [0, 0.62, 1],
    ),
  );

  SliverHeader({
    this.posterTag,
    required this.imageUrl,
    required this.minExtent,
    required this.maxExtent,
    this.videoUrl,
  }) : assert(maxExtent > minExtent);

  final String? posterTag;
  final String imageUrl;
  final String? videoUrl;
  @override
  final double minExtent;
  @override
  final double maxExtent;

  double get _posterHeight => maxExtent - minExtent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final collapse = (shrinkOffset / _posterHeight).clamp(0.0, 1.0);
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (imageUrl.isNotEmpty)
            PosterLight(
              key: ValueKey(imageUrl),
              image: CachedNetworkImageProvider(imageUrl),
              collapse: collapse,
            ),
          if (minExtent > 0)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: minExtent + 20,
              child: const DecoratedBox(decoration: _statusBarShade),
            ),
          Positioned.fill(
            top: minExtent,
            child: ClipRect(child: _foreground(context, collapse)),
          ),
        ],
      ),
    );
  }

  Widget _foreground(BuildContext context, double collapse) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    final fade = _posterFade.transform(collapse);
    return Stack(
      children: [
        // Keep the poster's layout stable while the viewport clips its edges.
        Positioned(
          left: 0,
          right: 0,
          top: reduced ? 0 : -_posterHeight * collapse * 0.36,
          height: reduced ? _posterHeight * (1 - collapse) : _posterHeight,
          child: HeroMode(
            enabled: fade < 1,
            child: Opacity(
              opacity: 1 - fade,
              child: Transform.scale(
                scale: reduced ? 1 : 1 - 0.10 * collapse,
                child: Center(child: _poster(context)),
              ),
            ),
          ),
        ),
        Padding(
          padding: const .only(left: 15, top: 15),
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            icon: const Icon(Icons.arrow_back),
          ),
        ),
        if (videoUrl != null)
          Positioned(
            right: 10,
            bottom: 5,
            child: ElevatedButton(
              onPressed: () async {
                if (await canLaunchUrlString(videoUrl!)) {
                  await launchUrlString(videoUrl!);
                } else {
                  throw 'Could not launch $videoUrl';
                }
              },
              child: Text(t.filmDetails.seeTrailer),
            ),
          ),
      ],
    );
  }

  Widget _poster(BuildContext context) {
    const fallback = Center(
      child: Icon(Icons.image_not_supported_rounded, size: 50),
    );
    if (imageUrl.isEmpty) return fallback;

    return PosterHero(
      tag: posterTag,
      child: SizedBox(
        width: (MediaQuery.sizeOf(context).width * 0.70).clamp(0.0, 270.0),
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fadeInDuration: Duration.zero,
          fit: BoxFit.fitWidth,
          errorWidget: (_, _, _) => fallback,
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(SliverHeader oldDelegate) =>
      posterTag != oldDelegate.posterTag ||
      imageUrl != oldDelegate.imageUrl ||
      videoUrl != oldDelegate.videoUrl ||
      minExtent != oldDelegate.minExtent ||
      maxExtent != oldDelegate.maxExtent;
}
