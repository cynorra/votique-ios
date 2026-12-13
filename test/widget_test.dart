import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:votique/core/backend/account_service.dart';
import 'package:votique/features/auth/providers/auth_provider.dart';
import 'package:votique/main.dart';

void main() {
  testWidgets('Votique App launches and transitions through splash screen',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          accountServiceProvider
              .overrideWithValue(AccountService(auth: MockFirebaseAuth())),
        ],
        child: const VotiqueApp(),
      ),
    );

    // Initial frame on Splash
    expect(find.text('VOTIQUE'), findsOneWidget);

    // Advance time past the 2200ms splash timer
    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    // Verify it navigates into Onboarding
    expect(find.text('Shape the Fashion'), findsOneWidget);
  });
}
