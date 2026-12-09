import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:family_tree_mobile/main.dart';

void main() {
  setUpAll(() {
    dotenv.testLoad(fileInput: 'API_BASE_URL=http://127.0.0.1:8000/api');
  });

  testWidgets('Salman Family App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SalmanFamilyApp());
    await tester.pumpAndSettle();
    expect(find.text('Salman Family'), findsWidgets);
  });
}
