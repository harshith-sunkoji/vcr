import 'package:flutter_test/flutter_test.dart';
import 'package:vcr/main.dart';  // Make sure to import the correct file containing MyApp.

void main() {
  testWidgets('Test Virtual Classroom App', (WidgetTester tester) async {
    // Build the widget tree
    await tester.pumpWidget(MyApp());
 // Use MyApp here

    // Add your tests here, e.g., check for widgets
    expect(find.text('Welcome to Your Virtual Classroom'), findsOneWidget);
  });
}
