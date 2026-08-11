import 'package:flutter_test/flutter_test.dart';

import 'package:appcircle_practice/main.dart';

void main() {
  testWidgets('Counter increments when CLICK ME is tapped', (tester) async {
    await tester.pumpWidget(const AppcirclePracticeApp());

    expect(find.text('My Test App'), findsOneWidget);
    expect(find.text('Appcircle Practice'), findsOneWidget);
    expect(find.text('Testing Flutter → Appcircle → Google Play'), findsOneWidget);
    expect(find.text('Counter: 0'), findsOneWidget);
    expect(find.text('Counter: 1'), findsNothing);

    await tester.tap(find.text('CLICK ME'));
    await tester.pump();

    expect(find.text('Counter: 0'), findsNothing);
    expect(find.text('Counter: 1'), findsOneWidget);
  });
}
