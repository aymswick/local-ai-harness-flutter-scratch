import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/header.dart';
import 'pages/home.dart';
import 'pages/vision.dart';
import 'pages/roadmap.dart';
import 'pages/sessions.dart';

/// The main component of your application.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div([
      const Header(),
      Router(routes: [
        Route(path: '/', builder: (context, state) => const Home()),
        Route(path: '/vision', builder: (context, state) => const VisionPage()),
        Route(path: '/roadmap', builder: (context, state) => const RoadmapPage()),
        Route(path: '/sessions', builder: (context, state) => const Sessions()),
      ]),
    ]);
  }

  @css
  static List<StyleRule> get styles => [
    css('div').styles(
      display: .flex,
      flexDirection: .column,
      minHeight: 100.vh,
    ),
  ];
}