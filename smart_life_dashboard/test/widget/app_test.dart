import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_life_dashboard/app.dart';

void main() {
  testWidgets('renders dashboard navigation', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SmartLifeApp()));
    await tester.pumpAndSettle();
    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Tasks'), findsWidgets);
    expect(find.text('Calendar'), findsOneWidget);
  });
}

