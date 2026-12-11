import 'package:depart_final/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('L\'écran principal affiche les deux boutons de test', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Tester Firestore'), findsOneWidget);
    expect(find.text('Tester Storage'), findsOneWidget);
  });
}
