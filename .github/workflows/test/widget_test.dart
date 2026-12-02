import 'package:flutter_test/flutter_test.dart';
import 'package:ai_studio/main.dart';

void main() {
  testWidgets('AI Studio home screen loads correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AIStudioApp());

    expect(find.text('AI Studio'), findsOneWidget);
    expect(find.text('Welcome to AI Studio'), findsOneWidget);
    expect(find.text('Create New Project'), findsOneWidget);
  });
}
