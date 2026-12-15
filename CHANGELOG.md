# Changelog

Every notable change to `@desnify/foundations` is listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/).

## [1.1.0] - 2026-12-15

### Added

- **Effects (49 tokens):**
  - Shadows in five sizes: `--ds-shadow-<size>-<x|y|blur|spread|color>`. Small, medium and large have a second layer, `--ds-shadow-<size>-2-*`.
  - Focus ring: `--ds-focus-ring-<x|y|blur|spread>`.
  - Background blurs: `--ds-blur-xsmall` to `--ds-blur-xlarge`.
- **Motion (9 tokens):** durations `--ds-motion-duration-0`, `150`, `300`, `500` and `1000`, and easings `--ds-motion-easing-linear`, `in`, `out` and `in-out`.
- **Opacity (10 tokens):** `--ds-opacity-0` to `--ds-opacity-100`.
- **Breakpoints (5 tokens):** `--ds-breakpoint-xsmall` (0), `small` (480), `medium` (768), `large` (1024) and `xlarge` (1440).
- **Border widths (2 tokens):** `--ds-border-width-125` (1.25) and `--ds-border-width-15` (1.5), also used for icon strokes.
- **Web only:** ready-to-use `--ds-shadow-<size>` and `--ds-focus-ring` values for `box-shadow`, and `dist/web/breakpoints.scss` for media queries.

### Changed

- **Renamed:** `--ds-color-blugary-tertiary` is now `--ds-color-bluegray-tertiary`, fixing a typo. The old name is gone, so replace it on every platform: `ds_color_bluegray_tertiary` on Android and `DS.colorBluegrayTertiary` on iOS.

### Deprecated

- `--ds-color-bg-disabled`, `--ds-color-fg-disabled`, `--ds-color-border-disabled` and `--ds-color-content-disabled`. Use `--ds-opacity-40` on the disabled state instead. They still work and will be removed in 2.0.0.

### Fixed

- **iOS:** transparent colours were read in the wrong channel order and displayed incorrectly.
- `--ds-color-secondary-hover` was fully transparent in light mode and dark on dark in dark mode.
- `--ds-color-bg-disabled` was dark on dark in dark mode.
- `--ds-color-indigo-primary` was pink in dark mode.
- `--ds-color-content-error-primary-alt` is now pure white in dark mode.
- The font family value is now `Inter` instead of `inter`.

## [1.0.0] - 2026-06-20

First release on npm: colour (light and dark), typography, spacing, width, height, corner radius and border tokens for Web (CSS), iOS (Swift) and Android (XML).

[1.1.0]: https://github.com/desnify/foundations/releases/tag/v1.1.0
[1.0.0]: https://www.npmjs.com/package/@desnify/foundations/v/1.0.0
