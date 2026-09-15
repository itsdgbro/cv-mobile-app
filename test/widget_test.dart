import 'package:flutter_test/flutter_test.dart';
import 'package:chimpvine_mobile_app/main.dart';

void main() {
  testWidgets('Splash screen displays the ChimpVine logo', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MainApp());

    expect(find.byType(Image), findsOneWidget);
  });
}
