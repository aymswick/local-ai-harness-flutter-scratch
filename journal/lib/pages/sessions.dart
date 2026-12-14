import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../data/content.dart';

/// Sessions page — timeline of all work sessions.
class Sessions extends StatelessComponent {
  const Sessions({super.key});

  @override
  Component build(BuildContext context) {
    return section([
      h1([.text('Sessions')]),
      p([.text('Timeline of work sessions')]),

      if (sessions.isEmpty)
        p([.text('No sessions recorded yet.')])
      else
        div([
          for (final session in sessions)
            div([
              div([
                h2([.text(session.dateLabel)]),
                span([.text(session.durationLabel)]),
              ]),
              if (session.notes != null && session.notes!.isNotEmpty)
                p([.text(session.notes!)]),
              if (session.decisions.isNotEmpty) ...[
                h3([.text('Decisions')]),
                ul([
                  for (final d in session.decisions)
                    li([.text(d)]),
                ]),
              ],
              if (session.openQuestions.isNotEmpty) ...[
                h3([.text('Open Questions')]),
                ul([
                  for (final q in session.openQuestions)
                    li([.text(q)]),
                ]),
              ],
            ]),
        ]),

      // Stats summary
      div([
        div([
          strong([.text('${computeStats().totalSessions}')]),
          .text(' sessions'),
        ]),
        div([
          strong([.text('${computeStats().totalDecisions}')]),
          .text(' decisions'),
        ]),
        div([
          strong([.text('${computeStats().totalQuestions}')]),
          .text(' questions'),
        ]),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('section').styles(
      maxWidth: 800.px,
      margin: Spacing.zero,
      padding: Spacing.all(2.rem),
    ),
    css('h1').styles(
      margin: Spacing.only(bottom: 0.5.rem),
      fontSize: 3.rem,
    ),
    css('p').styles(
      margin: Spacing.zero,
      color: const Color('#666666'),
    ),
    css('h2').styles(
      margin: Spacing.zero,
      fontSize: 1.5.rem,
    ),
    css('h3').styles(
      margin: Spacing.only(bottom: 0.5.rem),
      fontSize: 1.rem,
      color: const Color('#444444'),
    ),
    css('div').styles(
      margin: Spacing.only(bottom: 1.rem),
    ),
    css('span').styles(
      margin: Spacing.only(left: 1.rem),
      color: const Color('#666666'),
      fontSize: 0.9.rem,
    ),
    css('ul').styles(
      margin: Spacing.zero,
      padding: Spacing.only(left: 1.5.rem),
    ),
    css('strong').styles(
      color: const Color('#111111'),
    ),
  ];
}