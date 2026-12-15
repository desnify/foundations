# CLAUDE.md

Working context for Claude sessions on this repo. Not shipped to npm (`package.json` only publishes `dist/`).

## What this is

`@desnify/foundations`: the design tokens behind Desnify, built for Web (CSS), iOS (Swift) and Android (XML) with Style Dictionary v5.

**Desnify Foundations (Figma File) is the source of truth, the repo and Desnify Elements follow it.** Never invent, round, or "fix" a token value here. If a value is missing or looks wrong, ask Pir. Figma file key: `scytZqD6MKUFT7zzPJ3Z7k`.

## Where we stand

_Update this section at each milestone._

- **Published on npm:** 1.0.0.
- **On `main`, not yet published:** token fixes. Includes renaming `blugary-tertiary` → `bluegray-tertiary`, which needs a callout in the release notes.
- **Repo and Figma are in sync** (checked 2026-12-15, every variable in all 12 collections). The 1.1.0 tokens below are synced to the repo but not yet published.
- **Next, 1.1.0:** the "Foundations v2 token list" (Pir, 11 Dec 2026), all done in Figma and synced to the repo, shipped together with the fixes above. README, CHANGELOG and the version bump are written. Still to do: publish to npm (the changelog is dated 2026-12-15, so change it if publishing slips), then tag `v1.1.0` and create the GitHub release.
  1. Opacity: primitives `Opacity/opacity-0, 04 … 80, 100` (stored 0–100 in Figma, output as 0–1), plus `--ds-opacity-0` … `--ds-opacity-100` (10 tokens). Disabled components use `--ds-opacity-40`. The four disabled colour tokens (`--ds-color-bg-disabled`, `fg-disabled`, `border-disabled`, `content-disabled`, light and dark) are **deprecated** in 1.1.0 (description note, hidden from publishing in Figma) and get removed in 2.0.0.
  2. Border and icon stroke: icon strokes live in the Border group (not a separate group as the PDF proposed). Added `Border/border-125` = 1.25 and `Border/border-15` = 1.5 → `--ds-border-width-125`, `--ds-border-width-15`. Icon stroke 2 reuses `--ds-border-width-2`. Border names drop the decimal point (`05` = 0.5, `15` = 1.5, `125` = 1.25).
  3. Breakpoints: `--ds-breakpoint-xsmall` 0, `small` 480, `medium` 768, `large` 1024, `xlarge` 1440, from primitives `Breakpoint/breakpoint-*`.
  4. Motion, Polaris-style (no per-interaction tokens): primitives `Motion/duration-0, 150, 300, 500, 1000` (Figma Timing type, stored in seconds) and `Motion/easing-linear, in, out, in-out` (Figma Easing type, standard CSS curves), plus a Motion collection exposing `--ds-motion-duration-*` and `--ds-motion-easing-*` (9 tokens). Which interaction uses which duration and easing goes in DESIGN.md.
  5. Effects (all 20 Figma effect styles are bound to the tokens): 18 primitives, `Effects/position-*` (shared by X and Y), `Effects/blur-*` (shared by shadows and blurs) and `Effects/spread-*` (negatives are `spread-minus-N`). Shadow colours have no primitives of their own: the semantics alias `Alpha Colors/Black/black-*` (#0A0D14), replacing the old #2D3439. XLarge went from 20% to `black-24` (Pir's choice). Effects collection (49 tokens, grouped Shadow, Focus Ring, Blur): `--ds-shadow-<size>-<x|y|blur|spread|color>` for the first layer and `--ds-shadow-<size>-2-<…>` for the second (no number means the first layer, which is the top row in Figma's effects panel; the Plugin API's `effects` array is in the reverse order; CSS lists the top layer first), `--ds-focus-ring-<x|y|blur|spread>` and `--ds-blur-<size>`. Focus ring colours reuse the existing `--ds-color-*-focus` tokens.
  - Grouping: Motion and Effects primitives stay flat (`Effects/blur-4`, no subgroups); the Effects collection has one level of groups only (`Shadow`, `Focus Ring`, `Blur`), not split by size.
  - Typography labels: the 19 text variables that only held their own name were removed in Figma and the repo. They were never output, so this is not a breaking change.
  - Not tokens: overlap (negative gaps stay raw). Deferred: z-index.
  - iOS alpha fix: `UIColor(hex:)` in 1.0.0 read `#RRGGBBAA` as ARGB, so every see-through colour was wrong on iOS. Fixed in the build.
  - Kept on purpose: the 167 Figma colour styles. They duplicate the primitives and aren't linked to them, but are used about 1,131 times in the Foundations file.
  - Still open: check the motion curves against a live prototype.
- **Then 1.2.0, one to two weeks after 1.1.0:** AI and context files, DESIGN.md (rules) and AGENTS.md (overview and how to use the library), added to `files` in `package.json` so they ship.

## Layout

- `tokens/primitives.json`: raw values (colours, alpha colours, spacing, radius, typography, sizes, border, opacity, breakpoints, motion, effects). It is listed under `include`, so it's only used to resolve references and isn't output itself.
- `tokens/*.json`: the semantic tokens that get output.
  - `color.json` has separate `Light` and `Dark` groups.
  - Also `border`, `breakpoint`, `corner-radius`, `effects`, `height`, `motion`, `opacity`, `spacing`, `typography` and `width`.
  - Tokens use the DTCG format (`$value`, `$type`, and `$deprecated` for a note that every platform outputs).
- `style-dictionary.config.mjs`: name transforms and output formats for each platform.
- `CHANGELOG.md`: every notable change per version. Add changes under an `Unreleased` heading as they land.
- `dist/`: generated files. Never edit them by hand; rebuild instead.
  - `web/tokens.css`: `:root` plus `[data-theme="dark"]`. Web also gets joined values the other platforms don't have: `--ds-shadow-<size>` and `--ds-focus-ring` (pair it with a `--ds-color-*-focus` colour).
  - `web/breakpoints.scss`: breakpoints as Sass variables, because CSS variables don't work in media queries.
  - `ios/DesignTokens.swift`: the `DS` struct; colours switch between light and dark automatically.
  - `android/tokens.xml` and `tokens-night.xml`: names start with `ds_`; colours are ARGB.
  - Unit conversions: opacity 0–100 becomes 0–1 everywhere; durations are ms on web and Android, seconds on iOS; easings are `cubic-bezier()` on web, `CAMediaTimingFunction` on iOS and a `cubic-bezier()` string on Android.

## Build and check

```bash
npm run build
zsh scripts/verify.sh
```

- The "token collisions" warnings during the build are expected. They're the Light/Dark pairs.
- `verify.sh` checks the token counts on every platform and that CSS and Android use the same names. When tokens are added or removed on purpose, update the expected numbers at the top of the script.
- After any token edit, run both commands before committing.

## Naming conventions (don't change)

- Every token starts with `--ds-`.
- Use `corner-radius`, never `border-radius`.
- Widths are `--ds-width-*`, heights `--ds-height-*`, gaps and padding `--ds-spacing-*`, radius `--ds-corner-radius-*`.
- Semantic `-primary` tokens point to shade 600 of their family in light mode and shade 500 in dark mode.
- Android names start with `ds_`. Swift uses the `DS` struct.

## Working rules

- Only change what was asked. Don't reformat or reorder the token JSON.
- Commit straight to `main` (Pir is the only contributor), and only finished, checked work — push only when approved.
- **Never run `npm publish` without any approval.**
- Every version gets a GitHub release with public release notes, written for designers and developers outside the project. Show Pir the text before posting. Order: changelog and version bump, commit and push, npm publish, then the tag and GitHub release.
- Versioning:
  - Patch: fixes.
  - Minor: new tokens or new files.
  - Major (2.0.0): only for a planned set of breaking changes, such as renaming or removing tokens, changing the naming scheme, how dark mode is switched, units, or output file paths. Mark things as deprecated in minor releases first, then remove them together in the major release.
