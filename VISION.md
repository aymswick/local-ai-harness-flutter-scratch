---
title: Vision
description: Vision and architecture for metabuild.
permalink: /vision/
layout: default
---

# Vision: metabuild — an ambient engineering toolchain for Flutter/Dart development

## Core Goal
Build a narrowly focused IDE for Anthony Symkowick to build Flutter/Dart apps, with an LLM layer, enforcement of personal engineering principles, and integration with community-standard tools.

## Architecture Layers (as discussed)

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

## Tooling Choices (as discussed)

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

## Eval Rounds (as discussed)
1. **Enforcement Round** — does the generated scaffolding adhere to conventions?
2. **Compilation Round** — does it compile?
3. **Poke Round** — does a Maestro run pass?

## Current State
- Workspace: `/Users/aymswick/development/metabuild`
- Existing bricks: `/Users/aymswick/development/tonys-prefabs` (app + feature bricks)
- Local model server: oMLX at `http://127.0.0.1:8000/v1` (qwen4 + qwen3)
- opencode v2.5.1 configured with oMLX provider

## Open Questions
- What is the exact set of engineering principles to enforce? (Phase 1 work)
- What is the process for defining and updating principles? (Phase 1 work — the meta-layer)
- What is the relationship between the IDE and the existing bricks?
- How does the "engineering project" maintenance layer fit in?
- jj vs git: which VCS does the IDE layer target first?

Priority order and dependencies: see `ROADMAP.md`.