# Personalization in Marketing Communication: an interactive companion

An interactive website that explains, audits and reproduces

> Eisend, M., Niewiadomska, D., & van Noort, G. (2026). Personalization in marketing communication: A meta-analysis. *Journal of Marketing*. https://doi.org/10.1177/00222429261460888

using the authors' replication packet on Harvard Dataverse ([doi:10.7910/DVN/KJRWWM](https://doi.org/10.7910/DVN/KJRWWM)).

**Live site:** https://simrank-dm.github.io/CEP-CALIPER-Meta-Analysis-/personalization-in-marketing/

Built by Simran Kaur. Not affiliated with the paper's authors.

## What's inside

| Tab | Page | What it does |
|---|---|---|
| 1 | `index.qmd` | Overview, headline numbers, "understand this paper in 5 minutes" |
| 2 | `concepts.qmd` | Framework diagram, concepts and theories, five paradox models, expectations vs. results |
| 3 | `methods.qmd` | Research pipeline flowchart and step-by-step method |
| 4 | `studies.qmd` | Searchable explorer: paper → dataset → effect size, with summary bullets for every study |
| 5 | `results/*.qmd` | Forest plot, moderator coefficient plot and heatmap, J-curve, funnel plots, mediation, robustness |
| 6 | `dataverse.qmd`, `coding.qmd`, `explorer.qmd`, `reconciliation.qmd` | Repository, data dictionary, coding handbook, raw-data explorer with CSV export, sample reconciliation and data quality |
| 7 | `effect-sizes.qmd` | Effect-size primer and calculator |
| 8 | `reproducibility.qmd` | Reproducibility tracker, discrepancies, annotated code |
| 9 | `applications.qmd` | Marketing applications, kept separate from the findings |
| 10 | `limitations.qmd` | Authors' limitations and independent observations |
| 11 | `library.qmd`, `glossary.qmd` | Sources, BibTeX/RIS, included studies, glossary |
| — | `ask.qmd` | Ask anything: searchable bank of answered questions about the paper |

Every number on the site carries a provenance label: Reported, Dataverse, Reproduced, Calculated, Interpretation, Not reported, or Unable to verify.

## Reproducibility result

The authors' R scripts, run on their data with metafor 4.4.0, reproduce Table 6 (25 of 26 rows exactly; one has a transposed digit in the PDF), all 120 moderator coefficients in Table 7, Table 8 (to ±.003) and Table 9. Six misprints in the PDF tables were identified. See `reproducibility.qmd` and `data/processed/reproducibility_tracker.csv`.

## Repository layout

```
Personalization in Marketing/
├── _quarto.yml               site configuration (sidebar, theme, search)
├── *.qmd, results/*.qmd      pages
├── styles/                   light/dark themes and site CSS
├── scripts/
│   ├── 00_download_dataverse.py   fetch or decompress the Dataverse files, verify checksums
│   ├── 01_audit_dataverse.py      data dictionary, processed CSVs, reconciliation, coder agreement
│   ├── 02_reproduce.R             authors' models → data/reproduced/
│   ├── 03_compare.py              published vs. reproduced → reproducibility tracker
│   ├── 04_check_site.py           headless-browser check of rendered pages
│   └── 05_citations.py            BibTeX/RIS and included-study list
├── data/
│   ├── raw/dataverse_KJRWWM/      original files, never modified (personalization.sav stored gzipped)
│   ├── reported/                  Tables 5–9 transcribed from the PDF
│   ├── reproduced/                outputs of 02_reproduce.R
│   └── processed/                 derived datasets used by the site
├── downloads/                     citation files and study list
└── docs/ARCHITECTURE.md           how the site is built
```

## Rebuild everything

Requirements: Python 3.10+ (`pandas`, `pyreadstat`, `xlrd`), R 4.3+ (`metafor`, `haven`), and Quarto 1.4+.

```bash
cd "Personalization in Marketing"
pip install pandas pyreadstat xlrd
Rscript -e 'install.packages(c("metafor", "haven"))'

python3 scripts/00_download_dataverse.py   # or decompress the committed .gz
python3 scripts/01_audit_dataverse.py
Rscript scripts/02_reproduce.R              # ~5 minutes; FORCE=1 reruns Table 6
python3 scripts/03_compare.py
python3 scripts/05_citations.py
quarto preview                              # local site at http://localhost:4200
```

The site itself only needs Quarto to render. All charts are Observable JS and run in the browser from the CSV files, so no R or Python is needed at render time.

## Deployment

`.github/workflows/publish-personalization.yml` (at the repository root) renders this folder with Quarto on every push that touches it and deploys to GitHub Pages under `/personalization-in-marketing/`. One-time setup: **Settings → Pages → Source: GitHub Actions**.

To deploy somewhere else (Netlify, Cloudflare Pages), run `quarto render` and publish the `_site/` folder.

## Data and licensing

- The Dataverse files are redistributed in `data/raw/` for reproducibility. Check the license on the [Dataverse page](https://doi.org/10.7910/DVN/KJRWWM) before reuse.
- The article PDF is **not** included (publisher copyright). Cite and link it instead.
- Site code and text: MIT.

## Known limitations of this companion

- Web Appendices A–K are not in the Dataverse packet, so the search and PRISMA flow, published funnel plots and Web Appendix H sensitivity values aren't reproduced.
- The robustness check that excludes imaginary stimuli uses `imaginarystimulus` because the script's `IMAGINARYSTIMULUS_NEW` isn't in the released file.
- Path models were recomputed in closed form rather than in AMOS.
- The Dataverse version number could not be checked from the build environment.
