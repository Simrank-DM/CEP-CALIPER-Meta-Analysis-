# Architecture

## Design choices

**Quarto website, no frontend framework.** Quarto gives a sidebar, site search, breadcrumbs, light/dark themes, Mermaid diagrams and Observable JS (OJS) out of the box. Every interactive element (filters, tables, charts, the calculator) is OJS running in the browser, so a framework like React wasn't needed, and the site is plain static HTML that GitHub Pages can host.

**Analysis offline, rendering static.** R and Python run once, locally, and write CSVs. The site reads those CSVs with `FileAttachment`. Rendering needs only Quarto, which keeps the GitHub Actions build fast and avoids installing R in CI.

**Plot library.** The brief suggested Plotly. Observable Plot was used instead because it ships with Quarto's OJS runtime (no extra dependency), reacts directly to OJS inputs, and handles forest, coefficient, funnel and heatmap charts with very little code.

## Data flow

```
data/raw (Dataverse, read-only)
   │  01_audit_dataverse.py
   ▼
data/processed  ──────────────►  pages (OJS FileAttachment)
   ▲                                   ▲
   │  03_compare.py                    │
data/reported (PDF transcription) ─────┤
data/reproduced (02_reproduce.R) ──────┘
```

## Provenance labels

Defined in `styles/site.css` as `.src-rep`, `.src-dv`, `.src-repro`, `.src-calc`, `.src-int`, `.src-nr` and `.src-uv`. Use them in Markdown as `[Reported]{.src .src-rep}`.

## Color system

Set in `styles/light.scss` and `styles/dark.scss` as CSS variables:

| Meaning | Variable | Light |
|---|---|---|
| Research concepts | `--c-concept` | #1d4ed8 blue |
| Theory and hypotheses | `--c-theory` | #6d28d9 purple |
| Data and methodology | `--c-data` | #15803d green |
| Statistical findings | `--c-stats` | #0f766e teal |
| Limitations and warnings | `--c-warn` | #c2410c orange |

Content blocks use `.blk .blk-concept|theory|data|stats|warn`.

## Adding a page

1. Create `new-page.qmd`.
2. Add it to `website.sidebar.contents` in `_quarto.yml`.
3. Load data with `FileAttachment("data/processed/…csv").csv({typed: true})`. From `results/`, use `../data/…`.
4. Label every number with a provenance badge.

## Testing

`scripts/04_check_site.py` opens every rendered page in headless Chrome, reports console and OJS errors, and saves screenshots. Serve `_site/` first: `cd _site && python3 -m http.server 8765`.
