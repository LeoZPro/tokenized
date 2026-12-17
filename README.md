# tokenized

Design tokens for Flutter, read straight from the `BuildContext`.

```dart
Container(
  padding: context.tokens.insets.all200,
  decoration: BoxDecoration(borderRadius: context.tokens.radius.r100),
  child: Row(
    children: [
      Icon(Icons.star, size: context.tokens.size.s300),
      context.tokens.gap.s100,
      const Text('tokenized'),
    ],
  ),
)
```

No more magic numbers scattered across your widgets: every spacing, radius
and size comes from a single scale, defined once in your theme.

## Features

- **Spacing**: `context.tokens.space`, from `s25` to `s400`.
- **Border radius**: `context.tokens.radius`, `r50` to `r200` plus `full`,
  as ready-to-use `BorderRadius` values.
- **Size**: `context.tokens.size`, from `s50` to `s1600`, for icons, avatars,
  buttons and touch targets.
- **Insets**: `context.tokens.insets`, ready-to-use `EdgeInsets` such as
  `all200`, `h200` (horizontal) and `v200` (vertical).
- **Gaps**: `context.tokens.gap.s200`, an empty space that follows the
  direction of its `Row`, `Column` or `ListView`.
- **Relative to a base**: `100` equals the base (8 px by default), `200` is
  twice the base, `50` half of it.
- **Works out of the box**: standard scales are used when nothing is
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

### Read tokens

```dart
Padding(
  padding: EdgeInsets.symmetric(
    horizontal: context.tokens.space.s200, // 16
    vertical: context.tokens.space.s100, // 8
  ),
  child: child,
);

ClipRRect(borderRadius: context.tokens.radius.r150, child: image); // 12

SizedBox.square(dimension: context.tokens.size.s600, child: button); // 48
```

### Insets

Every spacing token comes as an `EdgeInsets` in three variants: `all`, `h`
(left and right) and `v` (top and bottom). Combine them with `+`:

```dart
Padding(padding: context.tokens.insets.all200, child: child); // 16 all around

Padding(
  padding: context.tokens.insets.h200 + context.tokens.insets.v100,
  child: child, // 16 left and right, 8 top and bottom
);
```

### Gaps

A gap only takes space along the main axis of its parent: its height in a
`Column`, its width in a `Row`, and the scroll axis in a `ListView`.
Anywhere else it is a square.

```dart
Column(
  children: [
    title,
    context.tokens.gap.s100, // 8 px high
    subtitle,
    context.tokens.gap.s300, // 24 px high
    Row(
      children: [
        icon,
        context.tokens.gap.s100, // 8 px wide
        label,
      ],
    ),
  ],
);
```

For the same spacing between every child, prefer the `spacing` parameter of
`Row` and `Column`: `Column(spacing: context.tokens.space.s200, ...)`.

Need a size outside the scale? Use `TokenizedGap(10)` directly.

### Customize the scales

Register every token family at once, computed from the base you pass:

```dart
MaterialApp(
  theme: ThemeData(
    extensions: TokenizedTheme.extensions(base: 4), // every 100 token = 4
  ),
);
```

Or register families individually, and override single tokens with
`copyWith`:

```dart
ThemeData(
  extensions: [
    TokenizedSpacing.fromBase(8),
    TokenizedRadius.standard.copyWith(r200: BorderRadius.circular(20)),
    TokenizedSize.standard.copyWith(s600: 44),
  ],
);
```

## Scales

Default values use a base of 8. Insets and gaps use the spacing scale.

### Spacing — `context.tokens.space`

| Token  | Multiplier | Default |
| ------ | ---------- | ------- |
| `s25`  | 0.25 ×     | 2       |
| `s50`  | 0.5 ×      | 4       |
| `s75`  | 0.75 ×     | 6       |
| `s100` | 1 ×        | 8       |
| `s125` | 1.25 ×     | 10      |
| `s150` | 1.5 ×      | 12      |
| `s175` | 1.75 ×     | 14      |
| `s200` | 2 ×        | 16      |
| `s225` | 2.25 ×     | 18      |
| `s250` | 2.5 ×      | 20      |
| `s275` | 2.75 ×     | 22      |
| `s300` | 3 ×        | 24      |
| `s325` | 3.25 ×     | 26      |
| `s350` | 3.5 ×      | 28      |
| `s375` | 3.75 ×     | 30      |
| `s400` | 4 ×        | 32      |

### Border radius — `context.tokens.radius`

| Token  | Multiplier | Default |
| ------ | ---------- | ------- |
| `r50`  | 0.5 ×      | 4       |
| `r100` | 1 ×        | 8       |
| `r150` | 1.5 ×      | 12      |
| `r200` | 2 ×        | 16      |
| `full` | fixed      | 999     |

### Size — `context.tokens.size`

| Token   | Multiplier | Default | Typical use              |
| ------- | ---------- | ------- | ------------------------ |
| `s50`   | 0.5 ×      | 4       | indicators, badges       |
| `s100`  | 1 ×        | 8       |                          |
| `s150`  | 1.5 ×      | 12      | small icon               |
| `s200`  | 2 ×        | 16      | inline icon              |
| `s250`  | 2.5 ×      | 20      | icon                     |
| `s300`  | 3 ×        | 24      | standard Material icon   |
| `s400`  | 4 ×        | 32      | large icon, small avatar |
| `s500`  | 5 ×        | 40      | avatar, compact button   |
| `s600`  | 6 ×        | 48      | minimum touch target     |
| `s700`  | 7 ×        | 56      | FAB, app bar             |
| `s800`  | 8 ×        | 64      | medium avatar            |
| `s1000` | 10 ×       | 80      |                          |
| `s1200` | 12 ×       | 96      | large avatar             |
| `s1600` | 16 ×       | 128     | illustration, thumbnail  |

## Additional information

Bug reports and feature requests are welcome on the
[issue tracker](https://github.com/LeoZPro/tokenized/issues).

Released under the [MIT License](LICENSE).
