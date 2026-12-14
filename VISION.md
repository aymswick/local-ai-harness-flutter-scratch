---
title: Vision
description: Vision and architecture for metabuild.
permalink: /vision/
layout: default
---

# Vision: metabuild — an ambient engineering toolchain for Flutter/Dart development

## What is this product

metabuild is a **narrowly focused IDE** for building Flutter/Dart apps, with an LLM layer, enforcement of personal engineering principles, and integration with community-standard tools.

It is not a general-purpose IDE. It is not a framework. It is a toolchain that orchestrates existing tools (flutter, mason, maestro, analyzers) and enforces a specific set of engineering principles.

## Goals

1. **Encode and enforce personal engineering principles** — taste, expertise, and preferences become explicit, versioned, machine-readable rules.
2. **Orchestrate community-standard tools** — the IDE wraps flutter, mason, maestro, and analyzers; it doesn't replace them.
3. **Manage bricks as first-class artifacts** — versioning, publishing, and local-path-vs-git-URL sourcing.
4. **Measure model output** — three eval rounds (Enforcement, Compilation, Poke) with two tracks (builder vs. reviewer).

## Non-goals

- Building a general-purpose IDE.
- Replacing community-standard tools (flutter, mason, maestro).
- Encoding principles that aren't first defined in a machine-readable form.

## The stack (at a glance)

```
┌─────────────────────────────────────────────────────────────┐
│  1. LLM Layer (serving: oMLX; orchestration: opencode→IDE) │
├─────────────────────────────────────────────────────────────┤
│  2. Principles + Enforcement (taste, expertise, preferences) │
├─────────────────────────────────────────────────────────────┤
│  3. Community Tools (flutter, mason, maestro, analyzers)     │
├─────────────────────────────────────────────────────────────┤
│  4. File-Editing Layer (LSP? direct file access? TBD)        │
├─────────────────────────────────────────────────────────────┤
│  5. Version Control (jj vs git, TBD)                         │
├─────────────────────────────────────────────────────────────┤
│  6. Project Maintenance (KanBan + comms, TBD)                │
├─────────────────────────────────────────────────────────────┤
│  7. Brick Authoring & Publishing (tonys-prefabs mgmt)        │
├─────────────────────────────────────────────────────────────┤
│  8. Principles Definition (the meta-layer)                   │
├─────────────────────────────────────────────────────────────┤
│  9. Model Routing & Context Management                       │
├─────────────────────────────────────────────────────────────┤
│ 10. Eval Infrastructure (3 rounds × 2 tracks)                 │
└─────────────────────────────────────────────────────────────┘
```

**Detail on each layer, the eval rounds, and the tooling choices: see `ROADMAP.md`.**

## Project maintenance / governance / motivator

metabuild tracks its own work habits and capacity. This is a live system, not a planned feature.

### Journal
- For this project only (not genericized yet)
- Creation is a human-in-the-loop process (agent asks what belongs, user's presentation preferences)
- Tracks work sessions, energy/capacity data points, and "losing steam" moments

### Timing
- "Dead timer" / Trello aging concept for the timing MVP
- Track "days since last entry" to create the decay visual
- Mobile delivery: needs to reach the phone without a new computer→android workflow

### Nudge
- Scheduled reminders that don't demand immediate work
- "metabuild isn't going anywhere — vision, roadmap, flow state, all still here. One tap and you're back in. No rush; it'll be here when you're ready."
- Delivery times scheduled server-side via ntfy's At/Timezone headers

**Open questions:**
- What's the simplest way to get the journal artifact to the phone with teasing reminders?
- How do we track "days since last entry" to create the decay visual?
- What's the minimum viable "reminder" that doesn't demand immediate work?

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

**Priority order, dependencies, and detailed layer descriptions: see `ROADMAP.md`.**

## Related documents
- [Principles](/principles/) — the rules metabuild enforces
- [Defaults](/defaults/) — the defaults ledger