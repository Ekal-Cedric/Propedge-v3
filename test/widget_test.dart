// PropEdge App — Basic smoke test
//
// Verifies the app boots without crashing.

import 'package:flutter_test/flutter_test.dart';
import 'package:propedge_glassmorphic_ui/main.dart';

void main() {
  testWidgets('App boots without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const PropEdgeApp());
    expect(find.byType(PropEdgeApp), findsOneWidget);
  });
}
