# Erasight brand

Shared identity for every Erasight application.

## What is here

- `tokens.css`: colour, font, layout and shape tokens. Import this in every app.
- `logo/`: the Erasight Lab logo (dark and light), symbol and app icon, as SVG with PNG exports.
- `icons/`: the 12 signal-set icons (96×96 SVG, stroke-only).
- `guidelines.html`: the reference page. Open it in a browser to read the rules.

## The rule

Only the accent colour changes per application. Font (Inter), spacing, radius, layout, components, neutrals and icon drawings stay the same.

## Using it in an application

```css
@import "brand/tokens.css";

:root {
  --accent: #7C5CFF;      /* this product's accent */
  --accent-ink: #0B0614;  /* text placed on the accent */
}
```

Do not override any other token. If a value needs to change for every product, change it in `tokens.css` so all applications pick it up together.

## Palette

| Token | Hex | Role |
| --- | --- | --- |
| `--ink` | #0B1220 | Page background |
| `--surface` | #111B2E | Cards and panels |
| `--line` | #1E2D47 | Borders and dividers |
| `--muted` | #8A9BB4 | Secondary text |
| `--text` | #E6EDF7 | Primary text |
| `--signal` | #22D3EE | Default accent |
| `--circuit` | #7C5CFF | Secondary accent |
| `--gold` | #C9A44C | Parent Erasight brand only |
| `--success` / `--warning` / `--danger` | #34D399 / #FBBF24 / #F87171 | Status |

## Icons

Icons are drawn once on a 96×96 grid with a 4px round-cap stroke. The files in `icons/` use Signal cyan. For another product, recolour the stroke to that product's accent and leave the drawing alone.

## Changing the brand

Edit `tokens.css` and `guidelines.html` together, then bump the version in the guidelines footer.

## Logo

The mark is a gradient hexagon holding an "E" whose middle bar ends in a circuit-trace node. Use the files in `logo/` unchanged: `erasight-lab-logo.svg` on dark backgrounds, `erasight-lab-logo-light.svg` on light ones, `erasight-lab-icon.svg` for app tiles and avatars. The wordmark is converted to outlines, so the SVGs need no fonts installed.
