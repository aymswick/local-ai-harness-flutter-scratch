import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/vision.dart';

/// Vision page — displays the current vision and architecture.
class VisionPage extends StatelessComponent {
  const VisionPage({super.key});

  @override
  Component build(BuildContext context) {
    return section([
      h1([.text(currentVision.title)]),
      p([.text(currentVision.coreGoal)]),

      h2([.text('Architecture Layers')]),
      for (var layer in currentVision.layers) ...[
        h3([.text(layer.title)]),
        if (layer.content.isNotEmpty)
          div([
            for (var paragraph in layer.content)
              p([.text(paragraph)]),
          ]),
      ],

      h2([.text('Tooling Choices')]),
      ul([
        for (var choice in currentVision.toolingChoices)
          li([.text(choice)]),
      ]),

      h2([.text('Eval Rounds')]),
      for (var round in currentVision.evalRounds)
        div([
          strong([.text('Round ${round.split(' ').first}')]),
          .text(' ${round.split(' ').skip(1).join(' ')}'),
        ]),

      h2([.text('Current State')]),
      p([.text(currentVision.currentState)]),

      h2([.text('Open Questions')]),
      ul([
        for (var question in currentVision.openQuestions)
          li([.text(question)]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('section').styles(
      maxWidth: 900.px,
      margin: Spacing.zero,
      padding: Spacing.symmetric(vertical: 2.rem, horizontal: 1.5.rem),
    ),
    css('h1').styles(
      margin: Spacing.only(bottom: 2.rem),
      fontSize: 2.5.rem,
      fontWeight: .w700,
      color: const Color('#111111'),
    ),
    css('h2').styles(
      margin: Spacing.symmetric(vertical: 2.rem, horizontal: 0.rem),
      fontSize: 1.75.rem,
      fontWeight: .w600,
      color: const Color('#222222'),
    ),
    css('h3').styles(
      margin: Spacing.only(top: 1.5.rem, bottom: 0.75.rem),
      fontSize: 1.35.rem,
      fontWeight: .w500,
      color: const Color('#333333'),
    ),
    css('h4').styles(
      margin: Spacing.symmetric(vertical: 0.75.rem, horizontal: 0.rem),
      fontSize: 1.15.rem,
      fontWeight: .w500,
      color: const Color('#444444'),
    ),
    css('p').styles(
      margin: Spacing.only(bottom: 1.25.rem),
      color: const Color('#555555'),
    ),
    css('ul').styles(
      margin: Spacing.only(bottom: 1.25.rem, top: 0.5.rem),
      padding: Spacing.only(left: 1.75.rem),
    ),
    css('ol').styles(
      margin: Spacing.only(bottom: 1.25.rem, top: 0.5.rem),
      padding: Spacing.only(left: 1.75.rem),
    ),
    css('li').styles(
      margin: Spacing.only(bottom: 0.6.rem),
      color: const Color('#444444'),
    ),
    css('strong').styles(
      color: const Color('#111111'),
      fontWeight: .w600,
    ),
  ];
}