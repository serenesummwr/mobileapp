import 'package:firstapp/main.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> tap(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Main page sends a String to page 2 and a Map to page 3', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('This is main Page'), findsOneWidget);

    await tap(tester, 'Go to Second Page');
    expect(find.text('The submitted data Hello World'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tap(tester, 'Go to Third Page');
    expect(
      find.text('Happy Birthday Pattama, you are 24 years old'),
      findsOneWidget,
    );
  });

  testWidgets('Pages 2 and 3 link to each other and to main without data', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tap(tester, 'Go to Second Page');
    await tap(tester, 'Go to Third Page');
    expect(find.text('This is third Page'), findsOneWidget);
    expect(
      find.text('Happy Birthday ไม่ทราบชื่อ, you are 0 years old'),
      findsOneWidget,
    );

    await tap(tester, 'Go to Second Page');
    expect(find.text('The submitted data No data'), findsOneWidget);

    await tap(tester, 'Go to Main Page');
    expect(find.text('This is main Page'), findsOneWidget);
  });
}
