import 'package:flutter_test/flutter_test.dart';
import 'package:module_control_2_flutter_advanced/main.dart';

void main() {
  testWidgets('головне меню Flutter Advanced відображається', (tester) async {
    await tester.pumpWidget(const AdvancedApp());

    expect(find.text('Flutter Advanced'), findsOneWidget);
    expect(find.text('Практичні завдання'), findsOneWidget);
    expect(find.text('Історія пошуку'), findsOneWidget);
    expect(find.text('Нотатки'), findsOneWidget);
    expect(find.text('Користувачі'), findsOneWidget);
  });
}
