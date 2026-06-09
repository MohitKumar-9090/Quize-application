import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz/app/smart_quiz_master_app.dart';

void main() {
  testWidgets('Smart Quiz App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartQuizMasterApp());
    expect(find.byType(SmartQuizMasterApp), findsOneWidget);
  });
}
