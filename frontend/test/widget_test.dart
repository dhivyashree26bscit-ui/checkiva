import 'package:flutter_test/flutter_test.dart';
import 'package:checkiva/app.dart';
import 'package:checkiva/screens/home_screen.dart';
import 'package:checkiva/screens/splash_screen.dart';
import 'package:checkiva/widgets/checkiva_logo.dart';

void main() {
  testWidgets('Checkiva splash screen displays branding and transitions home',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CheckivaApp());

    // Initial splash screen elements
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(CheckivaLogo), findsOneWidget);
    expect(find.text('Checkiva'), findsOneWidget);
    expect(find.text('Verify. Track. Simplify.'), findsOneWidget);

    // Advance past splash duration and route transition
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle(const Duration(milliseconds: 600));

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Checkiva'), findsOneWidget);
  });
}
