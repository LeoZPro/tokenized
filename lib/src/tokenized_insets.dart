import 'package:material_ui/material_ui.dart';

import 'tokenized_spacing.dart';

/// Ready-to-use [EdgeInsets] built from the spacing tokens, obtained with
/// `context.tokens.insets`.
///
/// For every spacing token there are three variants:
///
/// * `all200`: the same padding on every side,
/// * `h200`: horizontal (left and right) padding,
/// * `v200`: vertical (top and bottom) padding.
///
/// Combine them with `+`:
///
/// ```dart
/// Padding(
///   padding: context.tokens.insets.h200 + context.tokens.insets.v100,
///   child: child,
/// );
/// ```
///
/// The values follow the [TokenizedSpacing] of the theme.
extension type const TokenizedInsets(TokenizedSpacing _space) {
  /// `EdgeInsets.all(space.s25)` (2 by default).
  EdgeInsets get all25 => EdgeInsets.all(_space.s25);

  /// `EdgeInsets.all(space.s50)` (4 by default).
  EdgeInsets get all50 => EdgeInsets.all(_space.s50);

  /// `EdgeInsets.all(space.s75)` (6 by default).
  EdgeInsets get all75 => EdgeInsets.all(_space.s75);

  /// `EdgeInsets.all(space.s100)` (8 by default).
  EdgeInsets get all100 => EdgeInsets.all(_space.s100);

  /// `EdgeInsets.all(space.s125)` (10 by default).
  EdgeInsets get all125 => EdgeInsets.all(_space.s125);

  /// `EdgeInsets.all(space.s150)` (12 by default).
  EdgeInsets get all150 => EdgeInsets.all(_space.s150);

  /// `EdgeInsets.all(space.s175)` (14 by default).
  EdgeInsets get all175 => EdgeInsets.all(_space.s175);

  /// `EdgeInsets.all(space.s200)` (16 by default).
  EdgeInsets get all200 => EdgeInsets.all(_space.s200);

  /// `EdgeInsets.all(space.s225)` (18 by default).
  EdgeInsets get all225 => EdgeInsets.all(_space.s225);

  /// `EdgeInsets.all(space.s250)` (20 by default).
  EdgeInsets get all250 => EdgeInsets.all(_space.s250);

  /// `EdgeInsets.all(space.s275)` (22 by default).
  EdgeInsets get all275 => EdgeInsets.all(_space.s275);

  /// `EdgeInsets.all(space.s300)` (24 by default).
  EdgeInsets get all300 => EdgeInsets.all(_space.s300);

  /// `EdgeInsets.all(space.s325)` (26 by default).
  EdgeInsets get all325 => EdgeInsets.all(_space.s325);

  /// `EdgeInsets.all(space.s350)` (28 by default).
  EdgeInsets get all350 => EdgeInsets.all(_space.s350);

  /// `EdgeInsets.all(space.s375)` (30 by default).
  EdgeInsets get all375 => EdgeInsets.all(_space.s375);

  /// `EdgeInsets.all(space.s400)` (32 by default).
  EdgeInsets get all400 => EdgeInsets.all(_space.s400);

  /// Horizontal padding of `space.s25` (2 by default).
  EdgeInsets get h25 => EdgeInsets.symmetric(horizontal: _space.s25);

  /// Horizontal padding of `space.s50` (4 by default).
  EdgeInsets get h50 => EdgeInsets.symmetric(horizontal: _space.s50);

  /// Horizontal padding of `space.s75` (6 by default).
  EdgeInsets get h75 => EdgeInsets.symmetric(horizontal: _space.s75);

  /// Horizontal padding of `space.s100` (8 by default).
  EdgeInsets get h100 => EdgeInsets.symmetric(horizontal: _space.s100);

  /// Horizontal padding of `space.s125` (10 by default).
  EdgeInsets get h125 => EdgeInsets.symmetric(horizontal: _space.s125);

  /// Horizontal padding of `space.s150` (12 by default).
  EdgeInsets get h150 => EdgeInsets.symmetric(horizontal: _space.s150);

  /// Horizontal padding of `space.s175` (14 by default).
  EdgeInsets get h175 => EdgeInsets.symmetric(horizontal: _space.s175);

  /// Horizontal padding of `space.s200` (16 by default).
  EdgeInsets get h200 => EdgeInsets.symmetric(horizontal: _space.s200);

  /// Horizontal padding of `space.s225` (18 by default).
  EdgeInsets get h225 => EdgeInsets.symmetric(horizontal: _space.s225);

  /// Horizontal padding of `space.s250` (20 by default).
  EdgeInsets get h250 => EdgeInsets.symmetric(horizontal: _space.s250);

  /// Horizontal padding of `space.s275` (22 by default).
  EdgeInsets get h275 => EdgeInsets.symmetric(horizontal: _space.s275);

  /// Horizontal padding of `space.s300` (24 by default).
  EdgeInsets get h300 => EdgeInsets.symmetric(horizontal: _space.s300);

  /// Horizontal padding of `space.s325` (26 by default).
  EdgeInsets get h325 => EdgeInsets.symmetric(horizontal: _space.s325);

  /// Horizontal padding of `space.s350` (28 by default).
  EdgeInsets get h350 => EdgeInsets.symmetric(horizontal: _space.s350);

  /// Horizontal padding of `space.s375` (30 by default).
  EdgeInsets get h375 => EdgeInsets.symmetric(horizontal: _space.s375);

  /// Horizontal padding of `space.s400` (32 by default).
  EdgeInsets get h400 => EdgeInsets.symmetric(horizontal: _space.s400);

  /// Vertical padding of `space.s25` (2 by default).
  EdgeInsets get v25 => EdgeInsets.symmetric(vertical: _space.s25);

  /// Vertical padding of `space.s50` (4 by default).
  EdgeInsets get v50 => EdgeInsets.symmetric(vertical: _space.s50);

  /// Vertical padding of `space.s75` (6 by default).
  EdgeInsets get v75 => EdgeInsets.symmetric(vertical: _space.s75);

  /// Vertical padding of `space.s100` (8 by default).
  EdgeInsets get v100 => EdgeInsets.symmetric(vertical: _space.s100);

  /// Vertical padding of `space.s125` (10 by default).
  EdgeInsets get v125 => EdgeInsets.symmetric(vertical: _space.s125);

  /// Vertical padding of `space.s150` (12 by default).
  EdgeInsets get v150 => EdgeInsets.symmetric(vertical: _space.s150);

  /// Vertical padding of `space.s175` (14 by default).
  EdgeInsets get v175 => EdgeInsets.symmetric(vertical: _space.s175);

  /// Vertical padding of `space.s200` (16 by default).
  EdgeInsets get v200 => EdgeInsets.symmetric(vertical: _space.s200);

  /// Vertical padding of `space.s225` (18 by default).
  EdgeInsets get v225 => EdgeInsets.symmetric(vertical: _space.s225);

  /// Vertical padding of `space.s250` (20 by default).
  EdgeInsets get v250 => EdgeInsets.symmetric(vertical: _space.s250);

  /// Vertical padding of `space.s275` (22 by default).
  EdgeInsets get v275 => EdgeInsets.symmetric(vertical: _space.s275);

  /// Vertical padding of `space.s300` (24 by default).
  EdgeInsets get v300 => EdgeInsets.symmetric(vertical: _space.s300);

  /// Vertical padding of `space.s325` (26 by default).
  EdgeInsets get v325 => EdgeInsets.symmetric(vertical: _space.s325);

  /// Vertical padding of `space.s350` (28 by default).
  EdgeInsets get v350 => EdgeInsets.symmetric(vertical: _space.s350);

  /// Vertical padding of `space.s375` (30 by default).
  EdgeInsets get v375 => EdgeInsets.symmetric(vertical: _space.s375);

  /// Vertical padding of `space.s400` (32 by default).
  EdgeInsets get v400 => EdgeInsets.symmetric(vertical: _space.s400);
}
