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

  group('insets', () {
    testWidgets('follow the spacing of the theme', (tester) async {
      final tokens = await pumpTokens(
        tester,
        theme: ThemeData(extensions: [TokenizedSpacing.fromBase(4)]),
      );
      expect(tokens.insets.all100, const EdgeInsets.all(4));
      expect(tokens.insets.h200, const EdgeInsets.symmetric(horizontal: 8));
      expect(tokens.insets.v400, const EdgeInsets.symmetric(vertical: 16));
    });

    test('combine with +', () {
      const insets = TokenizedInsets(TokenizedSpacing.standard);
      expect(
        insets.h200 + insets.v100,
        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      );
    });
  });

  group('gap', () {
    /// Pumps [child] (built with the context) and returns the gap's size.
    Future<Size> gapSize(
      WidgetTester tester,
      Widget Function(BuildContext context) child, {
      ThemeData? theme,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Builder(builder: child),
        ),
      );
      // A theme change is animated by MaterialApp: wait for it to finish.
      await tester.pumpAndSettle();
      return tester.getSize(find.byType(TokenizedGap));
    }

    testWidgets('only takes the main axis of a Row', (tester) async {
      final size = await gapSize(
        tester,
        (context) => Center(
          child: Row(children: [const Text('a'), context.tokens.gap.s100]),
        ),
      );
      expect(size, const Size(8, 0));
    });

    testWidgets('only takes the main axis of a Column', (tester) async {
      final size = await gapSize(
        tester,
        (context) => Center(
          child: Column(children: [const Text('a'), context.tokens.gap.s200]),
        ),
      );
      expect(size, const Size(0, 16));
    });

    testWidgets('follows the scroll axis of a ListView', (tester) async {
      final size = await gapSize(
        tester,
        (context) => ListView(children: [context.tokens.gap.s300]),
      );
      expect(size.height, 24);
    });

    testWidgets('prefers the Flex axis over the scroll axis', (tester) async {
      final size = await gapSize(
        tester,
        (context) => ListView(
          children: [
            Row(children: [const Text('a'), context.tokens.gap.s100]),
          ],
        ),
      );
      expect(size, const Size(8, 0));
    });

    testWidgets('is a square elsewhere', (tester) async {
      final size = await gapSize(
        tester,
        (context) => Center(child: context.tokens.gap.s100),
      );
      expect(size, const Size.square(8));
    });

    testWidgets('updates when the theme changes', (tester) async {
      Widget build(BuildContext context) =>
          Center(child: Column(children: [context.tokens.gap.s100]));
      expect(await gapSize(tester, build), const Size(0, 8));
      expect(
        await gapSize(
          tester,
          build,
          theme: ThemeData(extensions: [TokenizedSpacing.fromBase(4)]),
        ),
        const Size(0, 4),
      );
    });
  });
}
