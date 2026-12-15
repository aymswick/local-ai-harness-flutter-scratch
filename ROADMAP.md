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

## Open Questions

- Exact set of engineering principles to enforce?
- Principles file format: YAML vs JSON-schema vs Dart-DSL?
- IDE ↔ bricks relationship: does the IDE author bricks, or only consume them?
- jj vs git: which VCS does the IDE layer target first?
- Maintenance layer: embedded IDE layer vs. companion tool?

## Related documents
- [Principles](/principles/) — the rules metabuild enforces
- [Defaults](/defaults/) — the defaults ledger