import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobileapp/main.dart';

void main() {
  testWidgets('Each tab shows its own page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Home Page Content'), findsOneWidget);

    final tabs = {
      Icons.abc: 'Second Page Content',
      Icons.cabin: 'Third Page Content',
      Icons.help: 'Forth Page Content',
      Icons.home: 'Home Page Content',
    };
    for (final tab in tabs.entries) {
      await tester.tap(find.byIcon(tab.key));
      await tester.pumpAndSettle();
      expect(find.text(tab.value), findsOneWidget);
      expect(find.textContaining('Page Content'), findsOneWidget);
    }
  });
}
