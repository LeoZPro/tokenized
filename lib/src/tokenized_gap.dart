import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

import 'tokenized_spacing.dart';

/// Gaps built from the spacing tokens, obtained with `context.tokens.gap`.
///
/// ```dart
/// Column(
///   children: [
///     title,
///     context.tokens.gap.s100,
///     subtitle,
///   ],
/// );
/// ```
///
/// See [TokenizedGap] for how the direction of a gap is resolved.
extension type const TokenizedGaps(TokenizedSpacing _space) {
  /// A gap of `space.s25` (2 by default).
  TokenizedGap get s25 => TokenizedGap(_space.s25);

  /// A gap of `space.s50` (4 by default).
  TokenizedGap get s50 => TokenizedGap(_space.s50);

  /// A gap of `space.s75` (6 by default).
  TokenizedGap get s75 => TokenizedGap(_space.s75);

  /// A gap of `space.s100` (8 by default).
  TokenizedGap get s100 => TokenizedGap(_space.s100);

  /// A gap of `space.s125` (10 by default).
  TokenizedGap get s125 => TokenizedGap(_space.s125);

  /// A gap of `space.s150` (12 by default).
  TokenizedGap get s150 => TokenizedGap(_space.s150);

  /// A gap of `space.s175` (14 by default).
  TokenizedGap get s175 => TokenizedGap(_space.s175);

  /// A gap of `space.s200` (16 by default).
  TokenizedGap get s200 => TokenizedGap(_space.s200);

  /// A gap of `space.s225` (18 by default).
  TokenizedGap get s225 => TokenizedGap(_space.s225);

  /// A gap of `space.s250` (20 by default).
  TokenizedGap get s250 => TokenizedGap(_space.s250);

  /// A gap of `space.s275` (22 by default).
  TokenizedGap get s275 => TokenizedGap(_space.s275);

  /// A gap of `space.s300` (24 by default).
  TokenizedGap get s300 => TokenizedGap(_space.s300);

  /// A gap of `space.s325` (26 by default).
  TokenizedGap get s325 => TokenizedGap(_space.s325);

  /// A gap of `space.s350` (28 by default).
  TokenizedGap get s350 => TokenizedGap(_space.s350);

  /// A gap of `space.s375` (30 by default).
  TokenizedGap get s375 => TokenizedGap(_space.s375);

  /// A gap of `space.s400` (32 by default).
  TokenizedGap get s400 => TokenizedGap(_space.s400);
}

/// An empty space of [extent] logical pixels along the main axis of its
/// parent.
///
/// * In a [Row], [Column] or any [Flex], it only takes [extent] along the
///   main axis, without affecting the cross axis.
/// * Otherwise, inside a scrollable such as a [ListView], it takes [extent]
///   along the scroll axis.
/// * Anywhere else, it is a square of [extent].
///
/// Usually obtained from the spacing tokens with `context.tokens.gap.s200`.
///
/// For identical spacing between every child of a [Row] or [Column], prefer
/// their `spacing` parameter.
class TokenizedGap extends LeafRenderObjectWidget {
  /// Creates a gap of [extent] logical pixels.
  const TokenizedGap(this.extent, {super.key}) : assert(extent >= 0);

  /// The size of the gap along the main axis.
  final double extent;

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderTokenizedGap(extent, _scrollAxis(context));

  @override
  void updateRenderObject(BuildContext context, RenderObject renderObject) {
    (renderObject as _RenderTokenizedGap)
      ..extent = extent
      ..scrollAxis = _scrollAxis(context);
  }

  static Axis? _scrollAxis(BuildContext context) {
    final direction = Scrollable.maybeOf(context)?.axisDirection;
    return direction == null ? null : axisDirectionToAxis(direction);
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DoubleProperty('extent', extent));
  }
}

class _RenderTokenizedGap extends RenderBox {
  _RenderTokenizedGap(this._extent, this._scrollAxis);

  double _extent;
  set extent(double value) {
    if (_extent == value) return;
    _extent = value;
    markNeedsLayout();
  }

  Axis? _scrollAxis;
  set scrollAxis(Axis? value) {
    if (_scrollAxis == value) return;
    _scrollAxis = value;
    markNeedsLayout();
  }

  /// The axis the gap extends along, or `null` to be a square.
  Axis? get _axis {
    final parent = this.parent;
    if (parent is RenderFlex) return parent.direction;
    return _scrollAxis;
  }

  Size get _preferredSize => switch (_axis) {
    Axis.horizontal => Size(_extent, 0),
    Axis.vertical => Size(0, _extent),
    null => Size.square(_extent),
  };

  @override
  double computeMinIntrinsicWidth(double height) => _preferredSize.width;

  @override
  double computeMaxIntrinsicWidth(double height) => _preferredSize.width;

  @override
  double computeMinIntrinsicHeight(double width) => _preferredSize.height;

  @override
  double computeMaxIntrinsicHeight(double width) => _preferredSize.height;

  @override
  Size computeDryLayout(covariant BoxConstraints constraints) =>
      constraints.constrain(_preferredSize);

  @override
  void performLayout() {
    size = constraints.constrain(_preferredSize);
  }
}
