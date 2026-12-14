---
title: Principles
description: The engineering principles the Personal IDE enforces.
permalink: /principles/
layout: default
---

# Principles

**Status:** Draft — Phase 1 (meta-layer) artifact. See `ROADMAP.md` § Phase 1.
This file is the source of truth for the rules the IDE enforces and the
assumptions it makes on the user's behalf. Machine-readable format is an open
Phase 1 decision (YAML rules file vs JSON schema + validator vs Dart-DSL);
until then this `.md` is the governing form.

**Promotion process:** stated preference → candidate rule (this file) →
enforced rule (a checker in `tool/` built against this file).

## 1. Good defaults

> **Principle.** The product makes one precise assumption per decision it
> controls and assumes it applies to all users. There is no configuration
> matrix, and the product ships no guidance about its own defaults — a user
> who wants to tweak a behavior gets a very short caution message pointing at
> the official third-party documentation, not a tutorial written by the IDE.

How a default gets chosen: the author finds the configuration that works for
them (validated on their own hardware, picked on benchmark results) and
assumes it applies to all users of the product.

### 1.1 Defaults ledger

The running list of assumptions the product makes, added to as they come to
mind. Each entry records four things:

| Field | Meaning |
|---|---|
| **Assumption** | The precise configuration the product ships |
| **Basis** | How the default was chosen / validated |
| **Caution shown** | The one-line message shown to a user who wants to tweak it |
| **Docs** | Link(s) the caution points at (official third-party docs, maintained by their authors) |

#### 1.1.1 Model configuration

**Assumption.**
- Default model: `mlx-community--Qwen4-35B-A3B-4bit` ("Qwen4 35B A3B (4-bit)"), served by oMLX at `http://127.0.0.1:8000/v1`.
- Fast tier (scout): `mlx-community--Qwen3.6-35B-A3B-4bit`.
- Limits: context 131,072 / output 8,192. (Raised from 65,536 per the approved `ROADMAP.md` § Phase 3 item.)
- Temperatures: plan 0.2, build 0.1, scout 0.1.
- Canonical source today: global opencode config at `~/.config/opencode/opencode.jsonc`, until the IDE owns model routing (`VISION.md` §9).

**Basis.** Picked on the best benchmark result on oMLX; validated on the 48GB M4 Pro.

**Caution shown.** "This is a pinned default. To tweak model configuration, see the official docs."

**Docs.**
- opencode (provider + model configuration): https://opencode.ai/docs/models
- oMLX (serving + model management): https://omlx.ai

### 1.2 Entry template

Copy this block for new entries:

```markdown
#### x.y.z <Area>

**Assumption.** <the precise configuration the product ships>

**Basis.** <how the default was chosen / validated>

**Caution shown.** "<the one-line user-facing caution>"

**Docs.** <link(s) to the official third-party documentation>
```

## 2. Technical documentation follows Diátaxis

> **Principle.** Every piece of technical documentation this project produces
> serves exactly one of four purposes — tutorial, how-to guide, reference, or
> explanation — and is written and organized around that purpose.

Rules this principle imposes:

1. Before writing, pick the document's quadrant:
   - **Tutorial** — learning-oriented; takes the reader by the hand
   - **How-to guide** — task-oriented; shows how to solve a specific problem
   - **Reference** — information-oriented; describes the machinery
   - **Explanation** — understanding-oriented; explains why
2. One document, one quadrant. If a page does two jobs, split it.
3. Documentation structure mirrors the four quadrants, not the code structure.
4. This file (`PRINCIPLES.md`), its ledger, and its entry template are
   strictly **reference** documents in Diátaxis terms: they state rules and
   link the official docs they follow, and nothing more.

**Official docs:** https://diataxis.fr

## 3. Changelogs follow Keep a Changelog

> **Principle.** The project — everything in this folder, which for now is one
> artifact — records its changes in a single `CHANGELOG.md` following the
> Keep a Changelog 1.1.0 conventions: curated, human-readable, and grouped by
> type.

Rules this principle imposes:

1. The file is named `CHANGELOG.md`, exactly, and there is only one for the
   whole project (the folder is the sole artifact).
2. Entries grouped by type: `Added`, `Changed`, `Deprecated`, `Removed`,
   `Fixed`, `Security`.
3. ISO 8601 dates (`YYYY-MM-DD`), latest version first, and an `Unreleased`
   section at the top for pending changes.
4. One entry per version; the same types of changes grouped together; no
   dumping git logs — each entry communicates the notable difference to the
   user.
5. The changelog text is written by the author alone. Agents never add
   changelog entries automatically: they only suggest, and the author
   instructs what gets logged.
6. Versions and sections are linkable, and the project adheres to Semantic
   Versioning (https://semver.org).

**Official docs:** https://keepachangelog.com/en/1.1.0/