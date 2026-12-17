# tokenized

Design tokens for Flutter, read straight from the `BuildContext`.

```dart
Padding(
  padding: EdgeInsets.all(context.tokens.space.s200),
  child: child,
)
```

No more magic numbers scattered across your widgets: every spacing comes
from a single scale, defined once in your theme.

## Features

- **Spacing scale** from `s25` to `s400`, in steps of 25.
- **Relative to a base**: `s100` equals the base (8 px by default),
  `s200` is twice the base, `s50` half of it.
- **Works out of the box**: a standard scale is used when nothing is
  configured.
- **Built on `ThemeExtension`**: per-theme values (light / dark, sub-trees),
  `copyWith` to override single tokens, and smooth `lerp` animations when the
  theme changes.

## Getting started

```sh
flutter pub add tokenized
```

```dart
import 'package:tokenized/tokenized.dart';
```

## Usage

### Read a token

```dart
SizedBox(height: context.tokens.space.s300); // 24

Padding(
  padding: EdgeInsets.symmetric(
    horizontal: context.tokens.space.s200, // 16
    vertical: context.tokens.space.s100, // 8
  ),
  child: child,
);
```

### Customize the scale

Register a `TokenizedSpacing` in your theme. Every token is computed from the
base you pass:

```dart
MaterialApp(
  theme: ThemeData(
    extensions: [TokenizedSpacing.fromBase(4)], // s100 = 4
  ),
);
```

Override individual tokens with `copyWith`:

```dart
TokenizedSpacing.standard.copyWith(s400: 40);
```

## Spacing scale

| Token  | Multiplier | Default (base 8) |
| ------ | ---------- | ---------------- |
| `s25`  | 0.25 ×     | 2                |
| `s50`  | 0.5 ×      | 4                |
| `s75`  | 0.75 ×     | 6                |
| `s100` | 1 ×        | 8                |
| `s125` | 1.25 ×     | 10               |
| `s150` | 1.5 ×      | 12               |
| `s175` | 1.75 ×     | 14               |
| `s200` | 2 ×        | 16               |
| `s225` | 2.25 ×     | 18               |
| `s250` | 2.5 ×      | 20               |
| `s275` | 2.75 ×     | 22               |
| `s300` | 3 ×        | 24               |
| `s325` | 3.25 ×     | 26               |
| `s350` | 3.5 ×      | 28               |
| `s375` | 3.75 ×     | 30               |
| `s400` | 4 ×        | 32               |

## Additional information

Bug reports and feature requests are welcome on the
[issue tracker](https://github.com/LeoZPro/tokenized/issues).

Released under the [MIT License](LICENSE).
