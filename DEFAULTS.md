---
title: Defaults
description: The defaults ledger — every assumption metabuild ships, with its basis, the caution shown to users, and links to the official docs.
permalink: /defaults/
layout: default
---

# Defaults ledger

The running list of assumptions the product makes, added to as they come to
mind. This is the detail behind the **Good defaults** principle in
`PRINCIPLES.md`. Each entry records four things:

| Field | Meaning |
|---|---|
| **Assumption** | The precise configuration the product ships |
| **Basis** | How the default was chosen / validated |
| **Caution shown** | The one-line message shown to a user who wants to tweak it |
| **Docs** | Link(s) the caution points at (official third-party docs, maintained by their authors) |

## Model configuration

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

## Entry template

Copy this block for new entries:

```markdown
## <Area>

**Assumption.** <the precise configuration the product ships>

**Basis.** <how the default was chosen / validated>

**Caution shown.** "<the one-line user-facing caution>"

**Docs.** <link(s) to the official third-party documentation>
```
