import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Size tokens of the design system: icons, avatars, buttons, touch targets.
///
/// The scale is expressed relative to a base value: `s100` equals the base
/// (8 logical pixels by default), `s300` is three times the base, and so on.
///
/// ```dart
/// Icon(Icons.home, size: context.tokens.size.s300); // 24
/// ```
@immutable
class TokenizedSize extends ThemeExtension<TokenizedSize> {
  /// Creates a size scale with explicit values for every token.
  const TokenizedSize({
    required this.s50,
    required this.s100,
    required this.s150,
    required this.s200,
    required this.s250,
    required this.s300,
    required this.s400,
    required this.s500,
    required this.s600,
    required this.s700,
    required this.s800,
    required this.s1000,
    required this.s1200,
    required this.s1600,
  });

  /// Creates the whole scale from a [base] value, where `s100 == base`.
  factory TokenizedSize.fromBase(double base) => TokenizedSize(
    s50: base * 0.5,
    s100: base,
    s150: base * 1.5,
    s200: base * 2,
    s250: base * 2.5,
    s300: base * 3,
    s400: base * 4,
    s500: base * 5,
    s600: base * 6,
    s700: base * 7,
    s800: base * 8,
    s1000: base * 10,
    s1200: base * 12,
    s1600: base * 16,
  );

  /// The default scale, based on 8 logical pixels.
  static const TokenizedSize standard = TokenizedSize(
    s50: 4,
    s100: 8,
    s150: 12,
    s200: 16,
    s250: 20,
    s300: 24,
    s400: 32,
    s500: 40,
    s600: 48,
    s700: 56,
    s800: 64,
    s1000: 80,
    s1200: 96,
    s1600: 128,
  );

  /// 0.5 × base (4 by default): indicators, badges.
  final double s50;

  /// 1 × base (8 by default).
  final double s100;

  /// 1.5 × base (12 by default): small icon.
  final double s150;

  /// 2 × base (16 by default): inline icon.
  final double s200;

  /// 2.5 × base (20 by default): icon.
  final double s250;

  /// 3 × base (24 by default): standard Material icon.
  final double s300;

  /// 4 × base (32 by default): large icon, small avatar.
  final double s400;

  /// 5 × base (40 by default): avatar, compact button.
  final double s500;

  /// 6 × base (48 by default): minimum Material touch target.
  final double s600;

  /// 7 × base (56 by default): FAB, app bar.
  final double s700;

  /// 8 × base (64 by default): medium avatar.
  final double s800;

  /// 10 × base (80 by default).
  final double s1000;

  /// 12 × base (96 by default): large avatar.
  final double s1200;

  /// 16 × base (128 by default): illustration, thumbnail.
  final double s1600;

  @override
  TokenizedSize copyWith({
    double? s50,
    double? s100,
    double? s150,
    double? s200,
    double? s250,
    double? s300,
    double? s400,
    double? s500,
    double? s600,
    double? s700,
    double? s800,
    double? s1000,
    double? s1200,
    double? s1600,
  }) {
    return TokenizedSize(
      s50: s50 ?? this.s50,
      s100: s100 ?? this.s100,
      s150: s150 ?? this.s150,
      s200: s200 ?? this.s200,
      s250: s250 ?? this.s250,
      s300: s300 ?? this.s300,
      s400: s400 ?? this.s400,
      s500: s500 ?? this.s500,
      s600: s600 ?? this.s600,
      s700: s700 ?? this.s700,
      s800: s800 ?? this.s800,
      s1000: s1000 ?? this.s1000,
      s1200: s1200 ?? this.s1200,
      s1600: s1600 ?? this.s1600,
    );
  }

  @override
  TokenizedSize lerp(TokenizedSize? other, double t) {
    if (other == null) return this;
    double l(double a, double b) => lerpDouble(a, b, t)!;
    return TokenizedSize(
      s50: l(s50, other.s50),
      s100: l(s100, other.s100),
      s150: l(s150, other.s150),
      s200: l(s200, other.s200),
      s250: l(s250, other.s250),
      s300: l(s300, other.s300),
      s400: l(s400, other.s400),
      s500: l(s500, other.s500),
      s600: l(s600, other.s600),
      s700: l(s700, other.s700),
      s800: l(s800, other.s800),
      s1000: l(s1000, other.s1000),
      s1200: l(s1200, other.s1200),
      s1600: l(s1600, other.s1600),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TokenizedSize &&
          s50 == other.s50 &&
          s100 == other.s100 &&
          s150 == other.s150 &&
          s200 == other.s200 &&
          s250 == other.s250 &&
          s300 == other.s300 &&
          s400 == other.s400 &&
          s500 == other.s500 &&
          s600 == other.s600 &&
          s700 == other.s700 &&
          s800 == other.s800 &&
          s1000 == other.s1000 &&
          s1200 == other.s1200 &&
          s1600 == other.s1600;

  @override
  int get hashCode => Object.hash(
    s50,
    s100,
    s150,
    s200,
    s250,
    s300,
    s400,
    s500,
    s600,
    s700,
    s800,
    s1000,
    s1200,
    s1600,
  );
}
