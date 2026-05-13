import 'package:flutter_test/flutter_test.dart';

import 'package:thinkweather_mobile/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('renders ThinkWeather shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ThinkWeatherApp()));
    await tester.pumpAndSettle();

    expect(find.text('ThinkWeather'), findsOneWidget);
    expect(find.text('Weather'), findsOneWidget);
  });
}
