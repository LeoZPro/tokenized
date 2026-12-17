import 'package:material_ui/material_ui.dart';
import 'package:tokenized/tokenized.dart';

void main() => runApp(const ExampleApp());

/// Registers a spacing scale in the theme and uses it in the widget tree.
class ExampleApp extends StatelessWidget {
  /// Creates the example app.
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'tokenized example',
      theme: ThemeData(
        // Optional: without it, the standard scale (base 8) is used.
        extensions: [TokenizedSpacing.fromBase(8)],
      ),
      home: const ExamplePage(),
    );
  }
}

/// A page laid out only with spacing tokens.
class ExamplePage extends StatelessWidget {
  /// Creates the example page.
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    final space = context.tokens.space;

    return Scaffold(
      appBar: AppBar(title: const Text('tokenized')),
      body: Padding(
        padding: EdgeInsets.all(space.s200),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Spacing tokens',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: space.s100),
            const Text(
              'Every gap on this page comes from context.tokens.space.',
            ),
            SizedBox(height: space.s300),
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
                    SizedBox(width: space.s400 * 3, child: Text(name)),
                    Container(
                      width: value,
                      height: space.s200,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    SizedBox(width: space.s100),
                    Text('${value.toStringAsFixed(0)} px'),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
