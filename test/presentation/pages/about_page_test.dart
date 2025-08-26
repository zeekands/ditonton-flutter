import 'package:ditonton/presentation/pages/about_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Page should display text and image',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: AboutPage()));

    expect(find.byKey(Key('about_page')), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(
        find.text(
            'Ditonton merupakan sebuah aplikasi katalog film dan series sederhana.'),
        findsOneWidget);
  });
}
