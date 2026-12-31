import 'package:flutter_test/flutter_test.dart';
import 'package:checkiva/app.dart';
import 'package:checkiva/screens/home_screen.dart';
import 'package:checkiva/screens/splash_screen.dart';
import 'package:checkiva/screens/welcome_screen.dart';
import 'package:checkiva/widgets/checkiva_logo.dart';

void main() {
  testWidgets('Checkiva flows from splash to welcome to home',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CheckivaApp());

    // Splash screen
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(CheckivaLogo), findsOneWidget);
    expect(find.text('Checkiva'), findsOneWidget);

    // Transition to Welcome screen
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle(const Duration(milliseconds: 600));

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Create Account'), findsOneWidget);

    // Tap Get Started -> Home screen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle(const Duration(milliseconds: 600));
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
