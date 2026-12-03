import 'package:flutter_test/flutter_test.dart';
import 'package:mat_tu/ui/storm_overlay.dart';

void main() {
  testWidgets('storm finishes after eight seconds', (tester) async {
    var finished = false;
    await tester.pumpWidget(StormOverlay(onFinished: () => finished = true));
    await tester.pump();

    await tester.pump(const Duration(milliseconds: 7999));
    expect(finished, isFalse);
    await tester.pump(const Duration(milliseconds: 2));
    expect(finished, isTrue);
  });
}
