import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Spacing tokens of the design system.
///
/// The scale is expressed relative to a base value: `s100` equals the
/// base (8 logical pixels by default), `s200` is twice the base,
/// `s50` half of it, and so on in steps of 25.
///
/// Register it in your theme to customize the values:
///
/// ```dart
/// ThemeData(extensions: [TokenizedSpacing.fromBase(8)]);
/// ```
@immutable
class TokenizedSpacing extends ThemeExtension<TokenizedSpacing> {
  /// Creates a spacing scale with explicit values for every token.
  const TokenizedSpacing({
    required this.s25,
    required this.s50,
    required this.s75,
    required this.s100,
    required this.s125,
    required this.s150,
    required this.s175,
    required this.s200,
    required this.s225,
    required this.s250,
    required this.s275,
    required this.s300,
    required this.s325,
    required this.s350,
    required this.s375,
    required this.s400,
  });

  /// Creates the whole scale from a [base] value, where `s100 == base`.
  factory TokenizedSpacing.fromBase(double base) => TokenizedSpacing(
    s25: base * 0.25,
    s50: base * 0.5,
    s75: base * 0.75,
    s100: base,
    s125: base * 1.25,
    s150: base * 1.5,
    s175: base * 1.75,
    s200: base * 2,
    s225: base * 2.25,
    s250: base * 2.5,
    s275: base * 2.75,
    s300: base * 3,
    s325: base * 3.25,
    s350: base * 3.5,
    s375: base * 3.75,
    s400: base * 4,
  );

  /// The default scale, based on 8 logical pixels.
  static const TokenizedSpacing standard = TokenizedSpacing(
    s25: 2,
    s50: 4,
    s75: 6,
    s100: 8,
    s125: 10,
    s150: 12,
    s175: 14,
    s200: 16,
    s225: 18,
    s250: 20,
    s275: 22,
    s300: 24,
    s325: 26,
    s350: 28,
    s375: 30,
    s400: 32,
  );

  /// 0.25 × base (2 by default).
  final double s25;

  /// 0.5 × base (4 by default).
  final double s50;

  /// 0.75 × base (6 by default).
  final double s75;

  /// 1 × base (8 by default).
  final double s100;

  /// 1.25 × base (10 by default).
  final double s125;

  /// 1.5 × base (12 by default).
  final double s150;

  /// 1.75 × base (14 by default).
  final double s175;

  /// 2 × base (16 by default).
  final double s200;

  /// 2.25 × base (18 by default).
  final double s225;

  /// 2.5 × base (20 by default).
  final double s250;

  /// 2.75 × base (22 by default).
  final double s275;

  /// 3 × base (24 by default).
  final double s300;

  /// 3.25 × base (26 by default).
  final double s325;

  /// 3.5 × base (28 by default).
  final double s350;

  /// 3.75 × base (30 by default).
  final double s375;

  /// 4 × base (32 by default).
  final double s400;

  @override
  TokenizedSpacing copyWith({
    double? s25,
    double? s50,
    double? s75,
    double? s100,
    double? s125,
    double? s150,
    double? s175,
    double? s200,
    double? s225,
    double? s250,
    double? s275,
    double? s300,
    double? s325,
    double? s350,
    double? s375,
    double? s400,
  }) {
    return TokenizedSpacing(
      s25: s25 ?? this.s25,
      s50: s50 ?? this.s50,
      s75: s75 ?? this.s75,
      s100: s100 ?? this.s100,
      s125: s125 ?? this.s125,
      s150: s150 ?? this.s150,
      s175: s175 ?? this.s175,
      s200: s200 ?? this.s200,
      s225: s225 ?? this.s225,
      s250: s250 ?? this.s250,
      s275: s275 ?? this.s275,
      s300: s300 ?? this.s300,
      s325: s325 ?? this.s325,
      s350: s350 ?? this.s350,
      s375: s375 ?? this.s375,
      s400: s400 ?? this.s400,
    );
  }

  @override
  TokenizedSpacing lerp(TokenizedSpacing? other, double t) {
    if (other == null) return this;
    double l(double a, double b) => lerpDouble(a, b, t)!;
    return TokenizedSpacing(
      s25: l(s25, other.s25),
      s50: l(s50, other.s50),
      s75: l(s75, other.s75),
      s100: l(s100, other.s100),
      s125: l(s125, other.s125),
      s150: l(s150, other.s150),
      s175: l(s175, other.s175),
      s200: l(s200, other.s200),
      s225: l(s225, other.s225),
      s250: l(s250, other.s250),
      s275: l(s275, other.s275),
      s300: l(s300, other.s300),
      s325: l(s325, other.s325),
      s350: l(s350, other.s350),
      s375: l(s375, other.s375),
      s400: l(s400, other.s400),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TokenizedSpacing &&
          s25 == other.s25 &&
          s50 == other.s50 &&
          s75 == other.s75 &&
          s100 == other.s100 &&
          s125 == other.s125 &&
          s150 == other.s150 &&
          s175 == other.s175 &&
          s200 == other.s200 &&
          s225 == other.s225 &&
          s250 == other.s250 &&
          s275 == other.s275 &&
          s300 == other.s300 &&
          s325 == other.s325 &&
          s350 == other.s350 &&
          s375 == other.s375 &&
          s400 == other.s400;

  @override
  int get hashCode => Object.hash(
    s25,
    s50,
    s75,
    s100,
    s125,
    s150,
    s175,
    s200,
    s225,
    s250,
    s275,
    s300,
    s325,
    s350,
    s375,
    s400,
  );
}
