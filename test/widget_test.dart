
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sisterhood_os/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(
        child: MyApp(),
      ),
    );

    // Verify that the header text appears.
    expect(find.text('Sisterhood'), findsOneWidget);
    expect(find.text('OS'), findsOneWidget);
    
    // Verify that "Service Provider" button exists.
    expect(find.text('Become a Service Provider'), findsOneWidget);
  });
}
