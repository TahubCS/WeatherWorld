import 'package:flutter_test/flutter_test.dart';

import 'package:weatherworld/main.dart';

void main() {
  testWidgets('WeatherWorld app renders home page', (WidgetTester tester) async {
    await tester.pumpWidget(const WeatherWorldApp());

    expect(find.byType(WeatherWorldApp), findsOneWidget);
    expect(find.byType(WeatherHomePage), findsOneWidget);
  });
}
