# Design System — Personal IDE Journal

> Source of truth for the site's visual language. The canonical stylesheet is
> `lib/styles.dart` (the only rendering source; per-page `@css` getters are dead code).
>
> This file also logs the **laws of UX** to review piece-by-piece when the
> principles layer (Roadmap Phase 1) is worked on.

---

## Identity: "Developer Console"

A dark, high-contrast terminal/IDE aesthetic that matches the project's own
subject (a personal IDE for Flutter/Dart development).

- **Mono accents** — dates, durations, phase labels, stats, technical data.
  Evokes the terminal.
- **Strong sans** — headings and body.
- **Deep-blue primary** `#01589B` — structure, links, brand.
- **Warm amber accent** — momentum (next action, active state). The
  Von Restorff / goal-gradient "pull" that draws the eye to what's next.

---

## Design tokens (CSS custom properties)

All color, type, spacing, and radius values live as tokens on `:root` and are
referenced via `var(--token)`. Dark is the default; light is a fallback via
`prefers-color-scheme`.

### Color — dark (default)

| Token | Value | Use |
|---|---|---|
| `--bg` | `#0B0E14` | Page background |
| `--bg-elevated` | `#11151D` | Page container |
| `--surface` | `#151A23` | Card background |
| `--surface-hover` | `#1A212D` | Card hover |
| `--border` | `#232B38` | Subtle border |
| `--border-strong` | `#2E3949` | Strong border |
| `--text` | `#E6EAF2` | Primary text |
| `--text-muted` | `#9AA5B8` | Secondary text |
| `--text-subtle` | `#5C6778` | Tertiary text |
| `--primary` | `#01589B` | Brand blue |
| `--primary-bright` | `#4DA3E8` | Interactive blue (links) |
| `--primary-soft` | `rgba(1,88,155,.15)` | Blue tint background |
| `--accent` | `#F5A524` | Amber (momentum) |
| `--accent-soft` | `rgba(245,165,36,.12)` | Amber tint background |

### Color — light (fallback)

| Token | Value |
|---|---|
| `--bg` | `#F7F8FA` |
| `--bg-elevated` | `#FFFFFF` |
| `--surface` | `#FFFFFF` |
| `--border` | `#E2E6EC` |
| `--text` | `#1A1F29` |
| `--text-muted` | `#5C6778` |
| `--primary-bright` | `#01589B` |

### Typography

- Sans: `system-ui, -apple-system, "Segoe UI", Inter, Roboto, sans-serif`
- Mono: `ui-monospace, "SF Mono", "JetBrains Mono", Menlo, Monaco, monospace`

### Type scale (rem)

`--text-xs: .75` · `--text-sm: .875` · `--text-base: 1` · `--text-lg: 1.125` ·
`--text-xl: 1.25` · `--text-2xl: 1.5` · `--text-3xl: 2` · `--text-4xl: 2.5`

### Spacing scale (rem)

`--space-1: .25` · `--space-2: .5` · `--space-3: .75` · `--space-4: 1` ·
`--space-5: 1.5` · `--space-6: 2` · `--space-8: 3` · `--space-12: 4`

### Radius

`--radius-sm: 6px` · `--radius-md: 10px` · `--radius-lg: 14px` · `--radius-full: 999px`

---

## Components

- **Header** — sticky top nav, brand + route links, active state.
- **Hero** — page title + tagline, strong top-of-page anchor (serial position).
- **Card** — bordered surface for grouped content (state, sessions, stats).
- **Chip / badge** — mono label for phase, workstream, duration.
- **Callout** — amber-accented "next action" (Von Restorff pull).
- **Stat grid** — mono numerals, auto-computed (Paradox of Active User).

---

## UX laws to review (piece-by-piece, at the principles layer)

Full list from https://lawsofux.com — review each against the design when
Roadmap Phase 1 (principles definition) is worked on:

1. Aesthetic–Usability Effect
2. Choice Overload (Paradox of Choice)
3. Chunking
4. Cognitive Bias
5. Cognitive Load
6. Doherty Threshold
7. Flow
8. Goal-Gradient Effect
9. Hick's Law
10. Jakob's Law
11. Common Region
12. Proximity
13. Prägnanz
14. Similarity
15. Uniform Connectedness
16. Mental Model
17. Miller's Law
18. Occam's Razor
19. Paradox of the Active User
20. Pareto Principle
21. Parkinson's Law
22. Peak–End Rule
23. Postel's Law
24. Selective Attention
25. Serial Position Effect
26. Tesler's Law
27. Von Restorff Effect
28. Working Memory
29. Zeigarnik Effect
30. (lawsofux list rotates; re-fetch at review time)