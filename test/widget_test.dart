import 'package:flutter_test/flutter_test.dart';
import 'package:aventra_inventory/main.dart';
import 'package:aventra_inventory/injection_container.dart';

void main() {
  setUp(() async {
    await sl.reset();
    configureDependencies();
  });

  tearDown(() async {
    await sl.reset();
  });

  testWidgets('Aventra Inventory app loads successfully',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AventraInventoryApp());

    // Wait for the simulated loading delay.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Inventory Management'), findsOneWidget);
    expect(find.text('Laptop'), findsOneWidget);
    expect(find.text('Mouse'), findsOneWidget);
  });
}
