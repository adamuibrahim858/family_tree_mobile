import 'package:flutter_test/flutter_test.dart';
import 'package:family_tree_mobile/main.dart';

void main() {
  testWidgets('Salman Family App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SalmanFamilyApp());
    await tester.pumpAndSettle();
    expect(find.text('Salman Family'), findsWidgets);
  });
}
