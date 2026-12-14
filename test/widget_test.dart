
import 'package:flutter_test/flutter_test.dart';
import 'package:frontend/main.dart';

void main() {
  testWidgets('Coolie No. 1 app launches', (WidgetTester tester) async {
    await tester.pumpWidget(const CoolieNo1App());

    expect(find.text('Coolie No. 1'), findsOneWidget);
  });
}
