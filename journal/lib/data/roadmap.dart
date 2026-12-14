/// Roadmap content encoded from ROADMAP.md.
library;

/// A phase in the roadmap.
class RoadmapPhase {
  final String id;
  final String title;
  final String goal;
  final List<String> work;
  final String gate;
  final String dependencies;

  const RoadmapPhase({
    required this.id,
    required this.title,
    required this.goal,
    required this.work,
    required this.gate,
    required this.dependencies,
  });
}

/// A milestone in the roadmap.
class RoadmapMilestone {
  final String id;
  final String title;
  final String description;

  const RoadmapMilestone({
    required this.id,
    required this.title,
    required this.description,
  });
}

/// The complete roadmap structure.
class Roadmap {
  final String title;
  final List<String> guidingPrinciples;
  final List<RoadmapPhase> phases;
  final List<RoadmapMilestone> milestones;
  final String dependencyGraph;

  const Roadmap({
    required this.title,
    required this.guidingPrinciples,
    required this.phases,
    required this.milestones,
    required this.dependencyGraph,
  });
}

/// Parsed roadmap data from ROADMAP.md.
final Roadmap currentRoadmap = Roadmap(
  title: 'Roadmap: Personal IDE for Flutter/Dart Development',
  guidingPrinciples: [
    'Deterministic before non-deterministic. Tools first, interface last.',
    'Principles are the source of truth. Enforcement rules must be defined before implementation.',
    'Every layer is testable standalone. Each phase ends with a gate: something that proves the phase is done.',
    'The eval loop drives development. Each phase\'s output must be measurable by the Enforcement / Compilation / Poke rounds.',
  ],
  phases: [
    RoadmapPhase(
      id: 'Phase 0',
      title: 'Workspace freeze',
      goal: 'This scratch repo becomes the permanent testbed, brick incubator, and app sandbox.',
      work: [
        'git init the workspace (currently not a repo)',
        'Lock VISION.md + ROADMAP.md as the governing docs',
        'Pin toolchain versions in a manifest (Flutter 3.44.3, Dart, mason_cli 0.1.4, mason 0.1.3, oMLX server)',
      ],
      gate: 'Repo exists, docs committed, toolchain manifest written.',
      dependencies: 'none',
    ),
    RoadmapPhase(
      id: 'Phase 1',
      title: 'Principles definition (the meta-layer)',
      goal: 'Anthony\'s taste, expertise, and preferences exist as explicit, versioned, machine-readable rules — not tacit knowledge in bricks.',
      work: [
        'Design the principles file format (machine-readable; candidates: YAML rules file, JSON schema + validator, or Dart-DSL)',
        'Define the promotion process: stated preference → candidate rule → enforced rule',
        'Encode the first principles draft from the bricks:',
        '  - Feature-first architecture (lib/<feature>/view + lib/<feature>/bloc)',
        '  - BLoC pattern (event/state/bloc triad; RepositoryProvider + BlocProvider at root; no direct repository access from widgets)',
        '  - go_router for routing; redirect logic for auth; no raw Navigator.push',
        'Decide where the rules live (workspace-level vs. promotable to ~/.config/opencode/)',
      ],
      gate: 'A draft PRINCIPLES.md (or equivalent machine-readable artifact) that a third party could implement a checker against.',
      dependencies: 'Phase 0',
    ),
    RoadmapPhase(
      id: 'Phase 2',
      title: 'Deterministic tooling',
      goal: 'Enforcement works standalone, before any IDE exists.',
      work: [
        'tool/new-app.dart — scaffold from bricks (flutter create --platforms all six → mason overlay → pub get)',
        'tool/add-feature.dart — add feature via brick + route/router wiring checklist',
        'tool/verify.dart — the mandatory gate: dart fmt + dart analyze + flutter test',
        'tool/enforce.dart — check scaffolding against the Phase 1 principles',
        'tool/compile.dart — per-platform build matrix (all six)',
        'tool/poke.dart — run Maestro flows',
        'Decision: plain Dart CLIs now; nocterm + nocterm_bloc TUI layer added in Phase 6',
      ],
      gate: 'All tools run green on a freshly scaffolded app from tonys-prefabs bricks.',
      dependencies: 'Phase 1',
    ),
    RoadmapPhase(
      id: 'Phase 3',
      title: 'Eval harness',
      goal: 'The three eval rounds run as repeatable, scored infrastructure — proving the toolchain and measuring the model.',
      work: [
        'Build the harness: prompt packs → opencode session against local Qwen4 → transcript capture → scoring',
        'Round 1: Enforcement — generated scaffolding adheres to conventions (scored by tool/enforce.dart + rubric)',
        'Round 2: Compilation — the generated app compiles for all six platforms (scored by tool/compile.dart)',
        'Round 3: Poke — a Maestro run passes against the running app (scored by tool/poke.dart)',
        'Two evaluation tracks, scored separately:',
        '  - Builder track: model writes features, fixes tests',
        '  - Reviewer track: model reviews a brick diff and catches convention violations',
        'Raise the oMLX context cap 65K → 128K in global opencode config (approved)',
      ],
      gate: 'All three rounds run end-to-end and produce a score report for both tracks.',
      dependencies: 'Phase 2',
    ),
    RoadmapPhase(
      id: 'Phase 4',
      title: 'Brick system',
      goal: 'Bricks are manageable artifacts, not loose files in a repo.',
      work: [
        'Fix known gaps in tonys-prefabs:',
        '  - Correct the feature brick\'s malformed repository: URL',
        '  - Decide on test/ directory policy (currently generated: none)',
        '  - Keep bricks "code-only" — no platform-folder generation; assembly stays in the harness layer',
        'Define brick versioning + publishing workflow (local path when editing; git URL when published)',
        'Design the brick registry/index for the IDE to consume',
      ],
      gate: 'A clean mason add from a published git URL works; local-path editing loop documented.',
      dependencies: 'Phases 1–2',
    ),
    RoadmapPhase(
      id: 'Phase 5',
      title: 'LLM integration (custom orchestration)',
      goal: 'Replace rented opencode orchestration with the IDE\'s own client.',
      work: [
        'Build the model client: oMLX API (OpenAI-compatible /v1), Bearer auth, streaming',
        'Model routing: which model serves which role (build/review/plan/scout)',
        'Context management: token budgeting, prefill cost on M4 Pro, the 128K window policy',
        'Tool-call loop: model proposes → tools execute → results fed back',
      ],
      gate: 'A scripted task (scaffold → feature → fix a failing test) completes end-to-end through the custom client without opencode.',
      dependencies: 'Phase 3',
    ),
    RoadmapPhase(
      id: 'Phase 6',
      title: 'IDE (nocterm TUI)',
      goal: 'The interface that ties layers 1–5 together: a narrowly focused IDE for Anthony Symkowick.',
      work: [
        'nocterm v0.9.0 + nocterm_bloc v1.1.0 as the TUI framework',
        'Layout: editor pane, tool runner, eval/verify output, git/jj status',
        'The tool surface from Phase 2 becomes the IDE\'s commands',
        'File-editing layer decision (LSP integration vs. direct file access)',
        'jj/git layer decision (which VCS first; jj\'s partial-commit/conflict model vs git)',
      ],
      gate: 'A full app feature can be built, verified, and reviewed entirely inside the IDE.',
      dependencies: 'Phases 1–5',
    ),
    RoadmapPhase(
      id: 'Phase 7',
      title: 'Maintenance layer',
      goal: 'Project management for AUDHD/engineer types, built on the IDE.',
      work: [
        'Advanced KanBan (task state as code? file-based? VCS-integrated?)',
        'Zulip-style comms: threading + reorganization as first-class operations',
        'TBD: relationship to the IDE (embedded layer vs. companion tool)',
      ],
      gate: 'TBD',
      dependencies: 'Phase 6',
    ),
  ],
  milestones: [
    RoadmapMilestone(
      id: 'M1',
      title: 'Phases 0–1',
      description: 'Principles exist as a machine-readable artifact; workspace is a git repo',
    ),
    RoadmapMilestone(
      id: 'M2',
      title: 'Phases 2–3',
      description: 'The full eval loop runs: scaffold → verify → build → poke, scored on both tracks',
    ),
    RoadmapMilestone(
      id: 'M3',
      title: 'Phase 4',
      description: 'Brick lifecycle (edit locally, publish, consume from URL) is closed',
    ),
    RoadmapMilestone(
      id: 'M4',
      title: 'Phase 5',
      description: 'opencode is no longer required — the custom client drives the tools',
    ),
    RoadmapMilestone(
      id: 'M5',
      title: 'Phase 6',
      description: 'The IDE is usable for daily app development',
    ),
    RoadmapMilestone(
      id: 'M6',
      title: 'Phase 7',
      description: 'The project manages itself',
    ),
  ],
  dependencyGraph:
      'P0 (workspace) ──> P1 (principles) ──> P2 (tooling) ──> P3 (evals)\n'
      '                                                                      │\n'
      'P4 (bricks) <───────────────────────────────────────────────────────┤\n'
      '                                                                      │\n'
      'P5 (LLM client) <───────────────────────────────────────────────────┘\n'
      '        │\n'
      '        v\n'
      'P6 (IDE) ──> P7 (maintenance)',
);