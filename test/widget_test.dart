import 'package:flutter_test/flutter_test.dart';
import 'package:etch/main.dart';

void main() {
  testWidgets('Etch intro renders', (WidgetTester tester) async {
    await tester.pumpWidget(const EtchApp());
    await tester.pump();
    expect(find.text('Get started'), findsOneWidget);
    expect(find.textContaining('Learn together'), findsOneWidget);
  });
}
