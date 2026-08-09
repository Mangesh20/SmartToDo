import 'package:flutter_test/flutter_test.dart';
import 'package:smart_todo/app/di/injection_container.dart' as di;
import 'package:smart_todo/main.dart';

void main() {
  setUpAll(() async {
    // Reset GetIt and re-init to ensure clean state
    await di.sl.reset();
    await di.init();
  });

  testWidgets('App displays title smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SmartTodoApp());

    // Verify that our app displays "Smart Todo" in the app bar.
    expect(find.text('Smart Todo'), findsOneWidget);
  });

  
}
