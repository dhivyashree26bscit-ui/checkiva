import 'package:flutter_test/flutter_test.dart';
import 'package:checkiva/app.dart';
import 'package:checkiva/widgets/checkiva_logo.dart';

void main() {
  testWidgets('Checkiva app renders branded header and logo',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CheckivaApp());
    expect(find.text('Checkiva'), findsOneWidget);
    expect(find.byType(CheckivaLogo), findsWidgets);
  });
}
