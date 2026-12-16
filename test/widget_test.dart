import 'package:flutter_test/flutter_test.dart';
import 'package:etch/main.dart';

void main() {
  testWidgets('Etch app renders home', (WidgetTester tester) async {
    await tester.pumpWidget(const EtchApp());
    await tester.pumpAndSettle();

    expect(find.text('etch'), findsWidgets);
    expect(find.textContaining('Learn something'), findsOneWidget);
    expect(find.text('Explore tutorials'), findsWidgets);
  });
}
