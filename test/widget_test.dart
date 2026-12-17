import 'package:firstapp/main.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Main sends data to each page and Go Back returns home', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    for (final entry in {
      'Second': 'Student: 11111',
      'Third': 'num: 0\ntext: from main page\nboolean: true',
      'Forth': 'telephone_number: 444444',
    }.entries) {
      await tap(tester, 'Go to ${entry.key} Page');
      expect(find.text(entry.value), findsOneWidget);
      await tap(tester, 'Go Back');
      expect(find.text('Main Page'), findsOneWidget);
    }
  });

  testWidgets('Second and Third link both ways and can return directly home', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tap(tester, 'Go to Second Page');
    await tap(tester, 'Go to Third Page');
    expect(find.textContaining('from second page'), findsOneWidget);
    await tap(tester, 'Go Back');
    expect(find.text('Student: 11111'), findsOneWidget);
    await tap(tester, 'Go to Third Page');
    await tap(tester, 'Go to Main Page');
    expect(find.text('Main Page'), findsOneWidget);
    await tap(tester, 'Go to Third Page');
    await tap(tester, 'Go to Second Page');
    expect(find.text('Student: 11111'), findsOneWidget);
    await tap(tester, 'Go to Main Page');
    expect(find.text('Main Page'), findsOneWidget);
  });
}
