import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/roadmap.dart';

/// Roadmap page — displays the current roadmap and phases.
class RoadmapPage extends StatelessComponent {
  const RoadmapPage({super.key});

  @override
  Component build(BuildContext context) {
    return section([
      h1([.text(currentRoadmap.title)]),

      h2([.text('Guiding Principles')]),
      ol([
        for (var principle in currentRoadmap.guidingPrinciples)
          li([.text(principle)]),
      ]),

      h2([.text('Phases')]),
      for (var phase in currentRoadmap.phases) ...[
        div([
          h3([.text('${phase.id} — ${phase.title}')]),
          p([.text(phase.goal)]),

          h4([.text('Work')]),
          ul([
            for (var item in phase.work)
              li([.text(item)]),
          ]),

          p([
            strong([.text('Gate: ')]),
            .text(phase.gate),
          ]),

          if (phase.dependencies != 'none')
            p([
              strong([.text('Dependencies: ')]),
              .text(phase.dependencies),
            ]),
        ]),
      ],

      h2([.text('Milestones')]),
      for (var milestone in currentRoadmap.milestones)
        div([
          strong([.text(milestone.id)]),
          .text(' ${milestone.description}'),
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
      margin: Spacing.symmetric(vertical: 1.25.rem, horizontal: 0.rem),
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