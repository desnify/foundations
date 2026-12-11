# CLAUDE.md

Working context for Claude sessions on this repo. Not shipped to npm (`package.json` only publishes `dist/`).

## What this is

`@desnify/foundations`: the design tokens behind Desnify, built for Web (CSS), iOS (Swift) and Android (XML) with Style Dictionary v5.

**Desnify Foundations (Figma File) is the source of truth, the repo and Desnify Elements follow it.** Never invent, round, or "fix" a token value here. If a value is missing or looks wrong, ask Pir. Figma file key: `scytZqD6MKUFT7zzPJ3Z7k`.

## Where we stand

_Update this section at each milestone._

- **Published on npm:** 1.0.0.
- **On `main`, not yet published:** token fixes. Includes renaming `blugary-tertiary` → `bluegray-tertiary`, which needs a callout in the release notes.
- **Repo and Figma are in sync** (checked 2026-12-11).
- **Next, 1.1.0:** new token groups (shadows, focus rings, background blurs, grids, Link text styles), shipped together with the fixes above.
- **Then 1.2.0, one to two weeks after 1.1.0:** AI and context files, DESIGN.md (rules) and AGENTS.md (overview and how to use the library), added to `files` in `package.json` so they ship.
- **Not planned yet:** motion tokens.

## Layout

- `tokens/primitives.json`: raw values (colours, alpha colours, spacing, radius, typography, sizes, border). It is listed under `include`, so it's only used to resolve references and isn't output itself.
- `tokens/*.json`: the semantic tokens that get output.
  - `color.json` has separate `Light` and `Dark` groups.
  - Also `border`, `corner-radius`, `height`, `spacing`, `typography` and `width`.
  - Tokens use the DTCG format (`$value`, `$type`).
- `style-dictionary.config.mjs`: name transforms and output formats for each platform.
- `dist/`: generated files. Never edit them by hand; rebuild instead.
  - `web/tokens.css`: `:root` plus `[data-theme="dark"]`.
  - `ios/DesignTokens.swift`: the `DS` struct; colours switch between light and dark automatically.
  - `android/tokens.xml` and `tokens-night.xml`: names start with `ds_`; colours are ARGB.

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
- Versioning:
  - Patch: fixes.
  - Minor: new tokens or new files.
  - Major (2.0.0): only for a planned set of breaking changes, such as renaming or removing tokens, changing the naming scheme, how dark mode is switched, units, or output file paths. Mark things as deprecated in minor releases first, then remove them together in the major release.
