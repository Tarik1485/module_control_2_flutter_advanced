import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:module_control_2_flutter_advanced/features/search/search_history_service.dart';
import 'package:module_control_2_flutter_advanced/features/search/search_history_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('введений запит з’являється в історії', (tester) async {
    SharedPreferences.setMockInitialValues({});

    final service = SearchHistoryService();

    await tester.pumpWidget(
      MaterialApp(
        home: SearchHistoryScreen(service: service),
      ),
    );

    await tester.enterText(
      find.byKey(const Key('searchField')),
      'Flutter testing',
    );

    await tester.tap(
      find.byKey(const Key('addSearchButton')),
    );

    await tester.pumpAndSettle();

    expect(find.text('Flutter testing'), findsOneWidget);
  });
}
