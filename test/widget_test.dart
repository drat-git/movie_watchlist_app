import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:movie_watchlist_app/data/movies_data.dart';
import 'package:movie_watchlist_app/main.dart';

void main() {
  testWidgets('each card opens the correct movie', (tester) async {
    await tester.pumpWidget(const MyApp());

    for (final movie in sampleMovies) {
      await tester.scrollUntilVisible(find.text(movie.title), 100);
      await tester.tap(find.text(movie.title));
      await tester.pumpAndSettle();

      expect(find.text(movie.title), findsWidgets);
      expect(find.image(AssetImage(movie.posterPath)), findsOneWidget);
      for (final actor in movie.cast) {
        expect(find.text(actor), findsOneWidget);
      }
      expect(find.text(movie.synopsis), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Movie Watchlist'), findsOneWidget);
    }
  });

  testWidgets('movie details and watchlist work', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Movie Watchlist'), findsOneWidget);
    expect(find.text('Inception'), findsOneWidget);

    await tester.tap(find.text('Inception'));
    await tester.pumpAndSettle();

    expect(find.text('Cast'), findsOneWidget);
    expect(find.text('Synopsis'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.bookmark_border));
    await tester.pump();
    expect(find.byIcon(Icons.bookmark), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('View Watchlist'));
    await tester.pumpAndSettle();

    expect(find.text('My Watchlist'), findsOneWidget);
    expect(find.text('Inception'), findsOneWidget);
    expect(find.text('Interstellar'), findsNothing);

    await tester.tap(find.text('Inception'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove from watchlist'));
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('No movies have been added yet.'), findsOneWidget);
  });
}
