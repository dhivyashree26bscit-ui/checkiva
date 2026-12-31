import 'package:flutter_test/flutter_test.dart';
import 'package:checkiva/app.dart';

void main() {
  testWidgets('Checkiva app renders title', (WidgetTester tester) async {
    await tester.pumpWidget(const CheckivaApp());
    expect(find.text('Checkiva'), findsOneWidget);
  });
}
