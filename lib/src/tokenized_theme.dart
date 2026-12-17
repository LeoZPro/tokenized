import 'package:material_ui/material_ui.dart';

import 'tokenized_radius.dart';
import 'tokenized_size.dart';
import 'tokenized_spacing.dart';

/// Helpers to register every token family in a [ThemeData] at once.
abstract final class TokenizedTheme {
  /// All token extensions, generated from the same [base] (8 by default).
  ///
  /// ```dart
  /// ThemeData(extensions: TokenizedTheme.extensions(base: 8));
  /// ```
  ///
  /// To add your own extensions as well, spread the list:
  /// `extensions: [...TokenizedTheme.extensions(), MyExtension()]`.
  static List<ThemeExtension<dynamic>> extensions({double base = 8}) => [
    TokenizedSpacing.fromBase(base),
    TokenizedRadius.fromBase(base),
    TokenizedSize.fromBase(base),
  ];
}
