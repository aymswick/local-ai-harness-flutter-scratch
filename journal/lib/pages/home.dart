import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../data/content.dart';

/// Dashboard page — project state at a glance.
class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    final stats = computeStats();
    final state = currentState;
    final now = DateTime.now();
    final daysSinceLastUpdate = now.difference(state.lastUpdate).inDays;

    return section([
      // Hero with project state
      div([
        h1([.text('Personal IDE')]),
        p([.text('Vision and roadmap for Anthony Symkowick\'s Flutter/Dart development environment')]),
      ]),

      // Quick links
      div([
        nav([
          Link(to: '/vision', child: .text('View Vision')),
          .text(' • '),
          Link(to: '/roadmap', child: .text('View Roadmap')),
          .text(' • '),
          Link(to: '/sessions', child: .text('View Sessions')),
        ]),
      ]),

      // Current state card
      div([
        h2([.text('Current State')]),
        div([
          div([
            span([.text('Phase')]),
            span([.text(state.currentPhase)]),
          ]),
          div([
            span([.text('Focus')]),
            span([.text(state.currentFocus)]),
          ]),
          div([
            span([.text('Since')]),
            span([.text('$daysSinceLastUpdate days')]),
          ]),
        ]),
      ]),

      // Active workstreams
      if (state.activeWorkstreams.isNotEmpty) ...[
        h2([.text('Active')]),
        div([
          for (var ws in state.activeWorkstreams)
            div([
              span([]),
              .text(ws),
            ]),
        ]),
      ],

      // Next action
      if (state.nextAction != null) ...[
        h2([.text('Next')]),
        div([
          h3([.text(state.nextAction!)]),
          if (state.nextActionDetail != null)
            p([.text(state.nextActionDetail!)]),
        ]),
      ],

      // Recent sessions
      h2([.text('Recent Sessions')]),
      if (sessions.isEmpty)
        p([.text('No sessions recorded yet.')])
      else
        div([
          for (final session in sessions.take(5))
            div([
              span([.text(session.dateLabel)]),
              span([.text(session.durationLabel)]),
            ]),
        ]),

      // Stats summary
      div([
        div([
          strong([.text('${stats.totalSessions}')]),
          .text(' sessions'),
        ]),
        div([
          strong([.text('${stats.totalDecisions}')]),
          .text(' decisions'),
        ]),
        div([
          strong([.text('${stats.totalQuestions}')]),
          .text(' questions'),
        ]),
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
      margin: Spacing.only(bottom: 1.5.rem),
      fontSize: 2.5.rem,
      fontWeight: .w700,
      color: const Color('#111111'),
    ),
    css('h2').styles(
      margin: Spacing.symmetric(vertical: 1.5.rem, horizontal: 0.rem),
      fontSize: 1.5.rem,
      fontWeight: .w600,
      color: const Color('#222222'),
    ),
    css('h3').styles(
      margin: Spacing.only(bottom: 0.75.rem),
      fontSize: 1.25.rem,
      fontWeight: .w500,
      color: const Color('#333333'),
    ),
    css('p').styles(
      margin: Spacing.only(bottom: 1.rem),
      color: const Color('#555555'),
    ),
    css('div').styles(
      margin: Spacing.only(bottom: 1.5.rem),
    ),
    css('span').styles(
      margin: Spacing.only(right: 1.rem),
      color: const Color('#666666'),
      fontSize: 0.95.rem,
    ),
    css('strong').styles(
      color: const Color('#111111'),
      fontWeight: .w600,
    ),
    css('nav').styles(
      margin: Spacing.symmetric(vertical: 1.5.rem, horizontal: 0.rem),
      display: .flex,
    ),
    css('nav a').styles(
      color: const Color('#0066cc'),
      textDecoration: TextDecoration(line: .underline),
      fontWeight: .w500,
    ),
    css('ul').styles(
      margin: Spacing.only(bottom: 1.rem, top: 0.5.rem),
      padding: Spacing.only(left: 1.5.rem),
    ),
    css('li').styles(
      margin: Spacing.only(bottom: 0.5.rem),
      color: const Color('#444444'),
    ),
  ];
}