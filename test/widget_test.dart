import 'package:flutter_test/flutter_test.dart';
import 'package:lab2_flutter_gui/main.dart';

void main() {
  testWidgets('App loads Material home', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Book Tickets'), findsOneWidget);
  });
}
