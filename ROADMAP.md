---
title: Roadmap
description: The phases and milestones for metabuild.
permalink: /roadmap/
layout: default
---

# Roadmap: metabuild — an ambient engineering toolchain for Flutter/Dart development

## Guiding Principles

1. **Deterministic before non-deterministic.** Everything the IDE does is an orchestration of tools that must already exist. Tools first, interface last.
2. **Principles are the source of truth.** No enforcement rule exists that isn't first defined in a machine-readable form.
3. **Every layer is testable standalone.** Each phase ends with a gate: something that proves the phase is done, verifiable without the next phase existing.
4. **The eval loop drives development.** Each phase's output must be measurable by the Enforcement / Compilation / Poke rounds.

## Layer Inventory (10 pieces, locked in)

| # | Layer | Status |
|---|-------|--------|
| 1 | LLM layer (serving: oMLX — kept; orchestration: opencode → IDE) | Rented today |
| 2 | "Anthony's taste" layer (principles + enforcement) | Implicit in bricks; must be made explicit |
| 3 | Community/official tools integration (flutter, mason, maestro, analyzers) | Available, unpinned |
| 4 | File-editing layer (LSP? direct file access?) | TBD |
| 5 | jj/git layer (Jujutsu VCS vs git) | TBD |
| 6 | "Engineering project" maintenance layer (KanBan + zulip comms) | TBD |
| 7 | Brick authoring & publishing (tonys-prefabs management) | Known gaps |
| 8 | Principles definition process (the meta-layer) | Unbuilt |
| 9 | Model routing & context management | opencode config today; IDE must own |
| 10 | Eval infrastructure (3 rounds × 2 tracks) | Rounds defined; harness unbuilt |

## Layer Details

### 1. LLM Layer
- Split into two halves:
  - **Serving half** (kept): oMLX at `http://127.0.0.1:8000/v1` serving qwen4 + qwen3
  - **Orchestration half** (replaced by the IDE): opencode is today's rented stopgap; the IDE owns this layer over time
- Context window: 128K (sweet spot for 48GB M4 Pro)

### 2. "Anthony's Taste, Expertise, and Preferences" Layer (with enforcement)
- Encode personal engineering principles
- Enforce via deterministic tools
- Examples:
  - Feature-first architecture (lib/<feature>/view + lib/<feature>/bloc)
  - BLoC pattern (event/state/bloc triad)
  - go_router for routing
  - RepositoryProvider + BlocProvider at app root
  - No direct repository access from widgets

### 3. "Community-Standard/Official Tools" Implementation Layer
- flutter cli (build, test, analyze)
- mason bricks (reusable code templates)
- maestro runner (mobile UI testing)
- analyzers (dart analyze, flutter_lints)
- The IDE wraps these tools, doesn't replace them

### 4. File-Editing Layer
- Code editing (LSP? direct file access?)
- TBD

### 5. jj/git Layer
- Version control (jj = Jujutsu VCS, or git)
- TBD

### 6. "Engineering Project" Maintenance Layer
- Project management for AUDHD/engineer types
- Advanced KanBan + zulipchat comms+threads+reorganization
- TBD

### 7. Brick Authoring & Publishing Layer
- Brick *consumption* (scaffolding tooling calls `mason add`) is distinct from brick *authoring*
- Current gaps in `tonys-prefabs`:
  - feature brick's `repository:` URL is malformed (`.../feature` is not a valid mason git source)
  - app brick generates no `test/` directory
  - app brick generates no platform folders (by design — the harness layer should own assembly)
- The IDE will need to manage bricks themselves: versioning, publishing, and the local-path-vs-git-URL sourcing question

### 8. Principles Definition Process
- The meta-layer: where do the rules live, in what machine-readable form, how are they versioned?
- How does a new preference get *promoted* into an enforced rule?
- Bricks encode taste implicitly; the layer must make it explicit and versioned

### 9. Model Routing & Context Management
- Today this lives in opencode's config: omlx provider, the 65K→128K context cap decision, plan/build/scout agent tiers
- The IDE needs its own equivalent: which model serves which role, when to raise context, prefill cost on a 48GB M4 Pro

### 10. Eval Infrastructure
- The three rounds (Enforcement, Compilation, Poke) need actual infrastructure: prompt packs, transcripts, scoring rubrics
- Two-track split: model as **builder** (writes features, fixes tests) vs. model as **reviewer** (catches convention violations), evaluated separately

## Evaluation Rounds

1. **Enforcement Round** — does the generated scaffolding adhere to conventions?
2. **Compilation Round** — does it compile?
3. **Poke Round** — does a Maestro run pass?

Two evaluation tracks, scored separately:
- **Builder track:** model writes features, fixes tests
- **Reviewer track:** model reviews a brick diff and catches convention violations

## Tooling Choices

### Nocterm (TUI framework)
- Package: `nocterm` v0.9.0 (norbert515, verified publisher)
- "If you know Flutter, you know Nocterm" — StatefulComponent, setState, Column/Row
- 192k downloads
- Companion: `nocterm_bloc` v1.1.0 (zoocityboy, verified publisher) — "Terminal-friendly Bloc & Cubit helpers"

### Dart CLI tools (deterministic scripts)
- Shape: command runner (`dart run`), composable, scriptable
- Purpose: enforce engineering principles, scaffold, verify, build
- Examples:
  - `tool/enforce.dart` — check scaffolding against conventions
  - `tool/compile.dart` — build matrix
  - `tool/poke.dart` — run Maestro
  - `tool/new-app.dart` — scaffold from bricks
  - `tool/add-feature.dart` — add feature via brick

## Phases

### Phase 0 — Workspace freeze
**Goal:** This repo becomes the permanent testbed, brick incubator, and app sandbox.
**Work:**
- Lock VISION.md + ROADMAP.md as the governing docs
- Pin toolchain versions in a manifest (Flutter 3.44.3, Dart, mason_cli 0.1.4, mason 0.1.3, oMLX server)
**Gate:** Repo exists, docs committed, toolchain manifest written.
**Dependencies:** none.

### Phase 1 — Principles definition (the meta-layer)
**Goal:** Anthony's taste, expertise, and preferences exist as explicit, versioned, machine-readable rules — not tacit knowledge in bricks.
**Work:**
- Design the principles file format (machine-readable; candidates: YAML rules file, JSON schema + validator, or Dart-DSL)
- Define the promotion process: stated preference → candidate rule → enforced rule
- Encode the first principles draft from the bricks:
  - Feature-first architecture (`lib/<feature>/view` + `lib/<feature>/bloc`)
  - BLoC pattern (event/state/bloc triad; RepositoryProvider + BlocProvider at root; no direct repository access from widgets)
  - go_router for routing; redirect logic for auth; no raw `Navigator.push`
- Decide where the rules live (workspace-level vs. promotable to `~/.config/opencode/`)
**Gate:** A draft `PRINCIPLES.md` (or equivalent machine-readable artifact) that a third party could implement a checker against.
**Dependencies:** Phase 0.

### Phase 2 — Deterministic tooling
**Goal:** Enforcement works standalone, before any IDE exists. Shape: standalone Dart CLIs invoked via a command runner (`dart run`), composable and scriptable.
**Work:**
- `tool/new-app.dart` — scaffold from bricks (`flutter create --platforms` all six → mason overlay → pub get)
- `tool/add-feature.dart` — add feature via brick + route/router wiring checklist
- `tool/verify.dart` — the mandatory gate: `dart fmt` + `dart analyze` + `flutter test`
- `tool/enforce.dart` — check scaffolding against the Phase 1 principles
- `tool/compile.dart` — per-platform build matrix (all six)
- `tool/poke.dart` — run Maestro flows
- Decision: plain Dart CLIs now; nocterm + nocterm_bloc TUI layer added in Phase 6
**Gate:** All tools run green on a freshly scaffolded app from `tonys-prefabs` bricks.
**Dependencies:** Phase 1 (tools enforce what principles define).

### Phase 3 — Eval harness
**Goal:** The three eval rounds run as repeatable, scored infrastructure — proving the toolchain and measuring the model.
**Work:**
- Build the harness: prompt packs → opencode session against local Qwen4 → transcript capture → scoring
- Round 1: **Enforcement** — generated scaffolding adheres to conventions (scored by `tool/enforce.dart` + rubric)
- Round 2: **Compilation** — the generated app compiles for all six platforms (scored by `tool/compile.dart`)
- Round 3: **Poke** — a Maestro run passes against the running app (scored by `tool/poke.dart`)
- Two evaluation tracks, scored separately:
  - **Builder track:** model writes features, fixes tests
  - **Reviewer track:** model reviews a brick diff and catches convention violations
- ~~Raise the oMLX context cap 65K → 128K in global opencode config (approved)~~ — **done**: `limit.context` set to 131,072 for both models in `~/.config/opencode/opencode.jsonc`.
**Gate:** All three rounds run end-to-end and produce a score report for both tracks.
**Dependencies:** Phase 2 (rounds are scored by the deterministic tools).

### Phase 4 — Brick system
**Goal:** Bricks are manageable artifacts, not loose files in a repo.
**Work:**
- Fix known gaps in `tonys-prefabs`:
  - Correct the feature brick's malformed `repository:` URL
  - Decide on `test/` directory policy (currently generated: none)
  - Keep bricks "code-only" — no platform-folder generation; assembly stays in the harness layer
- Define brick versioning + publishing workflow (local path when editing; git URL when published)
- Design the brick registry/index for the IDE to consume
**Gate:** A clean `mason add` from a published git URL works; local-path editing loop documented.
**Dependencies:** Phases 1–2 (bricks must satisfy the principles the tools enforce).

### Phase 5 — LLM integration (custom orchestration)
**Goal:** Replace rented opencode orchestration with the IDE's own client.
**Work:**
- Build the model client: oMLX API (OpenAI-compatible `/v1`), Bearer auth, streaming
- Model routing: which model serves which role (build/review/plan/scout)
- Context management: token budgeting, prefill cost on M4 Pro, the 128K window policy
- Tool-call loop: model proposes → tools execute → results fed back
**Gate:** A scripted task (scaffold → feature → fix a failing test) completes end-to-end through the custom client without opencode.
**Dependencies:** Phase 3 (the eval harness measures the custom client the same way it measured opencode).

### Phase 6 — IDE (nocterm TUI)
**Goal:** The interface that ties layers 1–5 together: a narrowly focused IDE for Anthony Symkowick.
**Work:**
- nocterm v0.9.0 + nocterm_bloc v1.1.0 as the TUI framework
- Layout: editor pane, tool runner, eval/verify output, git/jj status
- The tool surface from Phase 2 becomes the IDE's commands
- File-editing layer decision (LSP integration vs. direct file access)
- jj/git layer decision (which VCS first; jj's partial-commit/conflict model vs git)
**Gate:** A full app feature can be built, verified, and reviewed entirely inside the IDE.
**Dependencies:** Phases 1–5 (the IDE orchestrates what exists).

### Phase 7 — Maintenance layer
**Goal:** Project management for AUDHD/engineer types, built on the IDE.
**Work:**
- Advanced KanBan (task state as code? file-based? VCS-integrated?)
- Zulip-style comms: threading + reorganization as first-class operations
- TBD: relationship to the IDE (embedded layer vs. companion tool)
**Gate:** TBD.
**Dependencies:** Phase 6 (needs an IDE/project to manage).

## Dependency Graph

```
P0 (workspace) ──> P1 (principles) ──> P2 (tooling) ──> P3 (evals)
                                                                      │
P4 (bricks) <───────────────────────────────────────────────────────┤
                                                                      │
P5 (LLM client) <───────────────────────────────────────────────────┘
        │
        v
P6 (IDE) ──> P7 (maintenance)
```

Key constraint: Phases 0–3 are fully achievable with today's tooling and produce standalone value (the eval harness and deterministic tools remain useful even if the IDE is never built).

## Milestones

- **M1 (Phases 0–1):** Principles exist as a machine-readable artifact; workspace is a git repo
- **M2 (Phases 2–3):** The full eval loop runs: scaffold → verify → build → poke, scored on both tracks
- **M3 (Phase 4):** Brick lifecycle (edit locally, publish, consume from URL) is closed
- **M4 (Phase 5):** opencode is no longer required — the custom client drives the tools
- **M5 (Phase 6):** The IDE is usable for daily app development
- **M6 (Phase 7):** The project manages itself

## Open Questions (carried from VISION.md)

- Exact set of engineering principles to enforce (Phase 1)
- Principles file format: YAML vs JSON-schema vs Dart-DSL (Phase 1)
- IDE ↔ bricks relationship: does the IDE author bricks, or only consume them? (Phase 4)
- jj vs git: which VCS does the IDE layer target first? (Phase 6)
- Maintenance layer: embedded IDE layer vs. companion tool? (Phase 7)

## Related documents
- [Principles](/principles/) — the rules metabuild enforces
- [Defaults](/defaults/) — the defaults ledger