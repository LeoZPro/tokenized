import 'package:material_ui/material_ui.dart';

import 'tokenized_radius.dart';
import 'tokenized_size.dart';
import 'tokenized_spacing.dart';

/// Entry point to every design token, obtained with `context.tokens`.
///
/// It is a zero-cost wrapper around the [BuildContext]: each getter reads the
/// matching extension from the closest [Theme], and falls back to the standard
/// scale (base 8) when that extension is not registered.
extension type const TokenizedTokens._(BuildContext _context) {
  /// The spacing tokens, e.g. `context.tokens.space.s100`.
  ///
  /// Falls back to [TokenizedSpacing.standard].
  TokenizedSpacing get space => _read(TokenizedSpacing.standard);

  /// The border radius tokens, e.g. `context.tokens.radius.r100`.
  ///
  /// Falls back to [TokenizedRadius.standard].
  TokenizedRadius get radius => _read(TokenizedRadius.standard);

  /// The size tokens, e.g. `context.tokens.size.s300`.
  ///
  /// Falls back to [TokenizedSize.standard].
  TokenizedSize get size => _read(TokenizedSize.standard);

  T _read<T extends ThemeExtension<T>>(T fallback) =>
      Theme.of(_context).extension<T>() ?? fallback;
}

/// Access to the design tokens from a [BuildContext].
extension TokenizedContext on BuildContext {
  /// The design tokens, e.g. `context.tokens.space.s100`.
  TokenizedTokens get tokens => TokenizedTokens._(this);
}
