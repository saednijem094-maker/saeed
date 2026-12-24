# saeed
LIFE_HUB project

import 'package:flutter_test/flutter_test.dart';
import '../lib/main.dart';

void main() {
  testWidgets('LIFE HUB starts successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const LifeHubApp());

    expect(find.text('LIFE HUB'), findsOneWidget);
    expect(find.text('القصص'), findsOneWidget);
  });
}
