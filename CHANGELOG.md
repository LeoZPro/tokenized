## 0.3.0

* Insets: `context.tokens.insets` gives ready-to-use `EdgeInsets` for every
  spacing token, as `all200`, `h200` (horizontal) and `v200` (vertical).
  Combine them with `+`.
* Gaps: `context.tokens.gap.s200` spaces out the children of a `Row`,
  `Column` or `ListView`. The gap only takes space along the main axis of its
  parent (or the scroll axis), and is a square elsewhere.
* `TokenizedGap` widget, for a gap of any size.

## 0.2.0

* Border radius tokens: `TokenizedRadius` with `r50`, `r100`, `r150`, `r200`
  and `full`, read with `context.tokens.radius`. Tokens are `BorderRadius`
  values, ready for `BoxDecoration`, `ClipRRect` or `RoundedRectangleBorder`.
* Size tokens: `TokenizedSize` from `s50` to `s1600` (icons, avatars,
  buttons, touch targets), read with `context.tokens.size`.
* `TokenizedTheme.extensions(base:)` to register every token family in a
  `ThemeData` at once.

## 0.1.0

* Initial release.
* `TokenizedSpacing` theme extension with a spacing scale from `s25` to
  `s400` in steps of 25, relative to a base (8 px by default).
* `TokenizedSpacing.fromBase` to generate the scale from a custom base, and
  `TokenizedSpacing.standard` as the default scale.
* `context.tokens.space` to read the spacing tokens from the `BuildContext`,
  falling back to the standard scale when none is registered.
