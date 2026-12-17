## 0.1.0

* Initial release.
* `TokenizedSpacing` theme extension with a spacing scale from `s25` to
  `s400` in steps of 25, relative to a base (8 px by default).
* `TokenizedSpacing.fromBase` to generate the scale from a custom base, and
  `TokenizedSpacing.standard` as the default scale.
* `context.tokens.space` to read the spacing tokens from the `BuildContext`,
  falling back to the standard scale when none is registered.
