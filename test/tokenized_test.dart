import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tokenized/tokenized.dart';

void main() {
  test('fromBase(8) matches the standard scale', () {
    expect(TokenizedSpacing.fromBase(8), TokenizedSpacing.standard);
  });

  testWidgets('context.tokens.space falls back to the standard scale', (
    tester,
  ) async {
    late TokenizedSpacing spacing;
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) {
            spacing = context.tokens.space;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(spacing, TokenizedSpacing.standard);
  });

  testWidgets('context.tokens.space reads the theme extension', (tester) async {
    late TokenizedSpacing spacing;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(extensions: [TokenizedSpacing.fromBase(4)]),
        home: Builder(
          builder: (context) {
            spacing = context.tokens.space;
            return const SizedBox();
          },
        ),
      ),
    );
    expect(spacing.s100, 4);
    expect(spacing.s400, 16);
  });
}
