import 'package:cinema_city/UI/widgets/poster_hero.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'poster travels between the thumbnail and header in both directions',
    (tester) async {
      await tester.runAsync(PosterHero.preload);
      Widget poster(double width) => Center(
        child: PosterHero(
          tag: 'film',
          child: SizedBox(
            width: width,
            height: width * 1.5,
            child: const ColoredBox(color: Colors.blue),
          ),
        ),
      );
      await tester.pumpWidget(MaterialApp(home: poster(80)));
      final nav = tester.state<NavigatorState>(find.byType(Navigator));
      nav.push(PageRouteBuilder<void>(pageBuilder: (_, _, _) => poster(300)));
      Future<void> checkFlight(double end) async {
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 140));
        expect(
          tester.getSize(find.byType(ClipRRect)).width,
          inExclusiveRange(80, 300),
        );
        await tester.pumpAndSettle();
        expect(tester.getSize(find.byType(Hero)).width, end);
      }

      await checkFlight(300);
      nav.pop();
      await checkFlight(80);
    },
  );
}
