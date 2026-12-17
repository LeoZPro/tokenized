import 'package:material_ui/material_ui.dart';
import 'package:tokenized/tokenized.dart';

void main() => runApp(const ExampleApp());

/// Registers the token scales in the theme and uses them in the widget tree.
class ExampleApp extends StatelessWidget {
  /// Creates the example app.
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'tokenized example',
      theme: ThemeData(
        // Optional: without it, the standard scales (base 8) are used.
        extensions: TokenizedTheme.extensions(base: 8),
      ),
      home: const ExamplePage(),
    );
  }
}

/// A page laid out only with design tokens.
class ExamplePage extends StatelessWidget {
  /// Creates the example page.
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final space = tokens.space;
    final radius = tokens.radius;
    final size = tokens.size;
    final gap = tokens.gap;
    final insets = tokens.insets;
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleLarge;

    return Scaffold(
      appBar: AppBar(title: const Text('tokenized')),
      body: ListView(
        padding: insets.all200,
        children: [
          Text('Spacing', style: titleStyle),
          gap.s100,
          for (final (name, value) in [
            ('s50', space.s50),
            ('s100', space.s100),
            ('s200', space.s200),
            ('s400', space.s400),
          ])
            Padding(
              padding: EdgeInsets.only(bottom: space.s100),
              child: Row(
                children: [
                  SizedBox(width: size.s1000, child: Text(name)),
                  Container(
                    width: value,
                    height: size.s200,
                    color: colors.primary,
                  ),
                  gap.s100,
                  Text('${value.toStringAsFixed(0)} px'),
                ],
              ),
            ),
          gap.s300,
          Text('Radius', style: titleStyle),
          gap.s100,
          Wrap(
            spacing: space.s200,
            runSpacing: space.s200,
            children: [
              for (final (name, value) in [
                ('r50', radius.r50),
                ('r100', radius.r100),
                ('r150', radius.r150),
                ('r200', radius.r200),
                ('full', radius.full),
              ])
                Container(
                  width: size.s1000,
                  height: size.s700,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: value,
                  ),
                  child: Text(name),
                ),
            ],
          ),
          gap.s300,
          Text('Size', style: titleStyle),
          gap.s100,
          Wrap(
            spacing: space.s200,
            crossAxisAlignment: WrapCrossAlignment.end,
            children: [
              for (final value in [size.s200, size.s300, size.s400, size.s600])
                Icon(Icons.star, size: value, color: colors.primary),
              CircleAvatar(radius: size.s800 / 2, child: const Text('s800')),
            ],
          ),
          gap.s300,
          Text('Insets & gaps', style: titleStyle),
          gap.s100,
          Container(
            padding: insets.h200 + insets.v150,
            decoration: BoxDecoration(
              color: colors.secondaryContainer,
              borderRadius: radius.r150,
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, size: size.s300),
                gap.s150,
                const Expanded(
                  child: Text(
                    'Padding: insets.h200 + insets.v150, '
                    'icon spacing: gap.s150.',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
