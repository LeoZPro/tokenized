import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:tokenized/tokenized.dart';

/// Pumps an app with [theme] and returns the tokens read from its context.
Future<TokenizedTokens> pumpTokens(
  WidgetTester tester, {
  ThemeData? theme,
}) async {
  late TokenizedTokens tokens;
  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      home: Builder(
        builder: (context) {
          tokens = context.tokens;
          return const SizedBox();
        },
      ),
    ),
  );
  return tokens;
}

void main() {
  group('fromBase(8) matches the standard scale', () {
    test('space', () {
      expect(TokenizedSpacing.fromBase(8), TokenizedSpacing.standard);
    });
    test('radius', () {
      expect(TokenizedRadius.fromBase(8), TokenizedRadius.standard);
    });
    test('size', () {
      expect(TokenizedSize.fromBase(8), TokenizedSize.standard);
    });
  });

  test('radius.full does not depend on the base', () {
    expect(
      TokenizedRadius.fromBase(2).full,
      BorderRadius.circular(TokenizedRadius.fullValue),
    );
  });

  test('lerp interpolates halfway', () {
    expect(
      TokenizedSize.fromBase(4).lerp(TokenizedSize.fromBase(8), 0.5),
      TokenizedSize.fromBase(6),
    );
    expect(
      TokenizedRadius.fromBase(4).lerp(TokenizedRadius.fromBase(8), 0.5),
      TokenizedRadius.fromBase(6),
    );
  });

  testWidgets('context.tokens falls back to the standard scales', (
    tester,
  ) async {
    final tokens = await pumpTokens(tester);
    expect(tokens.space, TokenizedSpacing.standard);
    expect(tokens.radius, TokenizedRadius.standard);
    expect(tokens.size, TokenizedSize.standard);
  });

  testWidgets('context.tokens reads the theme extensions', (tester) async {
    final tokens = await pumpTokens(
      tester,
      theme: ThemeData(extensions: TokenizedTheme.extensions(base: 4)),
    );
    expect(tokens.space.s100, 4);
    expect(tokens.space.s400, 16);
    expect(tokens.radius.r100, BorderRadius.circular(4));
    expect(tokens.radius.r200, BorderRadius.circular(8));
    expect(tokens.size.s300, 12);
    expect(tokens.size.s1600, 64);
  });
}
