import 'package:material_ui/material_ui.dart';

import 'tokenized_spacing.dart';

/// Entry point to every design token, obtained with `context.tokens`.
///
/// It is a zero-cost wrapper around the [BuildContext]: each getter reads the
/// matching extension from the closest [Theme].
extension type const TokenizedTokens._(BuildContext _context) {
  /// The spacing tokens of the closest [Theme].
  ///
  /// Falls back to [TokenizedSpacing.standard] when no [TokenizedSpacing]
  /// extension is registered in the theme.
  TokenizedSpacing get space =>
      Theme.of(_context).extension<TokenizedSpacing>() ??
      TokenizedSpacing.standard;
}

/// Access to the design tokens from a [BuildContext].
extension TokenizedContext on BuildContext {
  /// The design tokens, e.g. `context.tokens.space.s100`.
  TokenizedTokens get tokens => TokenizedTokens._(this);
}
