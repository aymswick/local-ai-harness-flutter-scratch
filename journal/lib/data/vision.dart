/// Vision content encoded from VISION.md.
library;

/// A section in the vision document.
class VisionSection {
  final String title;
  final List<String> content;

  const VisionSection({
    required this.title,
    this.content = const [],
  });
}

/// The complete vision structure.
class Vision {
  final String title;
  final String coreGoal;
  final List<VisionSection> layers;
  final List<String> toolingChoices;
  final List<String> evalRounds;
  final String currentState;
  final List<String> openQuestions;

  const Vision({
    required this.title,
    required this.coreGoal,
    required this.layers,
    required this.toolingChoices,
    required this.evalRounds,
    required this.currentState,
    required this.openQuestions,
  });
}

/// Parsed vision data from VISION.md.
final Vision currentVision = Vision(
  title: 'Personal IDE for Flutter/Dart Development',
  coreGoal:
      'Build a narrowly focused IDE for Anthony Symkowick to build Flutter/Dart apps, with an LLM layer, enforcement of personal engineering principles, and integration with community-standard tools.',
  layers: [
    VisionSection(
      title: 'LLM Layer',
      content: [
        'Split into two halves:',
        '  - Serving half (kept): oMLX at http://127.0.0.1:8000/v1 serving qwen4 + qwen3',
        '  - Orchestration half (replaced by the IDE): opencode is today\'s rented stopgap; the IDE owns this layer over time',
        'Context window: 128K (sweet spot for 48GB M4 Pro)',
      ],
    ),
    VisionSection(
      title: '"Anthony\'s Taste, Expertise, and Preferences" Layer (with enforcement)',
      content: [
        'Encode personal engineering principles',
        'Enforce via deterministic tools',
        'Examples:',
        '  - Feature-first architecture (lib/<feature>/view + lib/<feature>/bloc)',
        '  - BLoC pattern (event/state/bloc triad)',
        '  - go_router for routing',
        '  - RepositoryProvider + BlocProvider at app root',
        '  - No direct repository access from widgets',
      ],
    ),
    VisionSection(
      title: '"Community-Standard/Official Tools" Implementation Layer',
      content: [
        'flutter cli (build, test, analyze)',
        'mason bricks (reusable code templates)',
        'maestro runner (mobile UI testing)',
        'analyzers (dart analyze, flutter_lints)',
        'The IDE wraps these tools, doesn\'t replace them',
      ],
    ),
    VisionSection(
      title: 'File-Editing Layer',
      content: ['Code editing (LSP? direct file access?)', 'TBD'],
    ),
    VisionSection(
      title: 'jj/git Layer',
      content: ['Version control (jj = Jujutsu VCS, or git)', 'TBD'],
    ),
    VisionSection(
      title: '"Engineering Project" Maintenance Layer',
      content: [
        'Project management for AUDHD/engineer types',
        'Advanced KanBan + zulipchat comms+threads+reorganization',
        'TBD',
      ],
    ),
    VisionSection(
      title: 'Brick Authoring & Publishing Layer',
      content: [
        'Brick consumption (scaffolding tooling calls mason add) is distinct from brick authoring',
        'Current gaps in tonys-prefabs:',
        '  - feature brick\'s repository: URL is malformed',
        '  - app brick generates no test/ directory',
        '  - app brick generates no platform folders (by design — the harness layer should own assembly)',
        'The IDE will need to manage bricks themselves: versioning, publishing, and the local-path-vs-git-URL sourcing question',
      ],
    ),
    VisionSection(
      title: 'Principles Definition Process',
      content: [
        'The meta-layer: where do the rules live, in what machine-readable form, how are they versioned?',
        'How does a new preference get promoted into an enforced rule?',
        'Bricks encode taste implicitly; the layer must make it explicit and versioned',
      ],
    ),
    VisionSection(
      title: 'Model Routing & Context Management',
      content: [
        'Today this lives in opencode\'s config: omlx provider, the 65K→128K context cap decision, plan/build/scout agent tiers',
        'The IDE needs its own equivalent: which model serves which role, when to raise context, prefill cost on a 48GB M4 Pro',
      ],
    ),
    VisionSection(
      title: 'Eval Infrastructure',
      content: [
        'The three rounds (Enforcement, Compilation, Poke) need actual infrastructure: prompt packs, transcripts, scoring rubrics',
        'Two-track split: model as builder (writes features, fixes tests) vs. model as reviewer (catches convention violations), evaluated separately',
      ],
    ),
  ],
  toolingChoices: [
    'Nocterm (TUI framework)',
    '  - Package: nocterm v0.9.0 (norbert515, verified publisher)',
    '  - "If you know Flutter, you know Nocterm" — StatefulComponent, setState, Column/Row',
    '  - 192k downloads',
    '  - Companion: nocterm_bloc v1.1.0 (zoocityboy, verified publisher) — "Terminal-friendly Bloc & Cubit helpers"',
    'Dart CLI tools (deterministic scripts)',
    '  - Shape: command runner (dart run), composable, scriptable',
    '  - Purpose: enforce engineering principles, scaffold, verify, build',
  ],
  evalRounds: [
    'Enforcement Round — does the generated scaffolding adhere to conventions?',
    'Compilation Round — does it compile?',
    'Poke Round — does a Maestro run pass?',
  ],
  currentState:
      'Workspace: /Users/aymswick/development/local-ai-harness-flutter-scratch\nExisting bricks: /Users/aymswick/development/tonys-prefabs (app + feature bricks)\nLocal model server: oMLX at http://127.0.0.1:8000/v1 (qwen4 + qwen3)\nopencode v2.5.1 configured with oMLX provider',
  openQuestions: [
    'What is the exact set of engineering principles to enforce? (Phase 1 work)',
    'What is the process for defining and updating principles? (Phase 1 work — the meta-layer)',
    'What is the relationship between the IDE and the existing bricks?',
    'How does the "engineering project" maintenance layer fit in?',
    'jj vs git: which VCS does the IDE layer target first?',
  ],
);