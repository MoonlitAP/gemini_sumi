import 'package:flutter_test/flutter_test.dart';
import 'package:gemini_sumi/main.dart';

void main() {
  testWidgets('Gemini Sumi loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const GeminiSumi());

    expect(find.text('GEMINI SUMI'), findsOneWidget);
  });
}
