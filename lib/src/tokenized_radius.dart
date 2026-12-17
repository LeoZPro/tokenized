import 'package:material_ui/material_ui.dart';

/// Border radius tokens of the design system.
///
/// The scale is expressed relative to a base value: `r100` equals the base
/// (8 logical pixels by default), `r200` is twice the base and `r50` half of
/// it. [full] is a very large radius, for pill shapes and round buttons.
///
/// Tokens are [BorderRadius] values, ready to be passed to `BoxDecoration`,
/// `ClipRRect` or `RoundedRectangleBorder`:
///
/// ```dart
/// DecoratedBox(
///   decoration: BoxDecoration(borderRadius: context.tokens.radius.r100),
/// );
/// ```
@immutable
class TokenizedRadius extends ThemeExtension<TokenizedRadius> {
  /// Creates a radius scale with explicit values for every token.
  const TokenizedRadius({
    required this.r50,
    required this.r100,
    required this.r150,
    required this.r200,
    this.full = const BorderRadius.all(Radius.circular(fullValue)),
  });

  /// Creates the whole scale from a [base] value, where `r100` is a circular
  /// radius of [base]. [full] does not depend on the base.
  factory TokenizedRadius.fromBase(double base) => TokenizedRadius(
    r50: BorderRadius.circular(base * 0.5),
    r100: BorderRadius.circular(base),
    r150: BorderRadius.circular(base * 1.5),
    r200: BorderRadius.circular(base * 2),
  );

  /// The radius used by [full]: large enough to fully round any widget.
  static const double fullValue = 999;

  /// The default scale, based on 8 logical pixels.
  static const TokenizedRadius standard = TokenizedRadius(
    r50: BorderRadius.all(Radius.circular(4)),
    r100: BorderRadius.all(Radius.circular(8)),
    r150: BorderRadius.all(Radius.circular(12)),
    r200: BorderRadius.all(Radius.circular(16)),
  );

  /// 0.5 × base (4 by default).
  final BorderRadius r50;

  /// 1 × base (8 by default).
  final BorderRadius r100;

  /// 1.5 × base (12 by default).
  final BorderRadius r150;

  /// 2 × base (16 by default).
  final BorderRadius r200;

  /// Fully rounded corners ([fullValue]), for pill shapes and round buttons.
  final BorderRadius full;

  @override
  TokenizedRadius copyWith({
    BorderRadius? r50,
    BorderRadius? r100,
    BorderRadius? r150,
    BorderRadius? r200,
    BorderRadius? full,
  }) {
    return TokenizedRadius(
      r50: r50 ?? this.r50,
      r100: r100 ?? this.r100,
      r150: r150 ?? this.r150,
      r200: r200 ?? this.r200,
      full: full ?? this.full,
    );
  }

  @override
  TokenizedRadius lerp(TokenizedRadius? other, double t) {
    if (other == null) return this;
    BorderRadius l(BorderRadius a, BorderRadius b) =>
        BorderRadius.lerp(a, b, t)!;
    return TokenizedRadius(
      r50: l(r50, other.r50),
      r100: l(r100, other.r100),
      r150: l(r150, other.r150),
      r200: l(r200, other.r200),
      full: l(full, other.full),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TokenizedRadius &&
          r50 == other.r50 &&
          r100 == other.r100 &&
          r150 == other.r150 &&
          r200 == other.r200 &&
          full == other.full;

  @override
  int get hashCode => Object.hash(r50, r100, r150, r200, full);
}
