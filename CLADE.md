# CLADE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Quick start commands

### Build PDF (xelatex)
- Primary entrypoint: [thesis-template.tex](thesis-template.tex)
- Output: `thesis-template.pdf`

```bash
xelatex -interaction=nonstopmode -halt-on-error thesis-template.tex
xelatex -interaction=nonstopmode -halt-on-error thesis-template.tex
```

Run twice if `tableofcontents` or cross-references look stale.

### Clean auxiliary files
Deletes typical LaTeX build artifacts.

```bash
rm -f *.aux *.bbl *.blg *.log *.out *.toc *.lof *.lot *.lot *.nav *.snm *.synctex.gz *.fls
rm -f thesis-template.pdf
```

## Repository architecture (big picture)

- Document class: [shnuthesis.cls](shnuthesis.cls)
  - Defines the thesis layout, typography, page geometry, cover page (`\makecover`), declaration (`\makedeclaration`), abstract environments, and the table-of-contents formatting.
  - Centralizes fonts via the project-local `fonts/` directory (preferred) and falls back to system fonts if project fonts are missing.
  - Provides an image placeholder macro: `\placeholder{width}{vspace}{text}`.

- Main thesis document: [thesis-template.tex](thesis-template.tex)
  - Uses `\documentclass{shnuthesis}`.
  - Sets thesis metadata (`\title{}`, `\etitle{}`, `\college{}`, `\major{}`, `\author{}`, `\studentid{}`, `\advisor{}`, `\thesisdate{year}{month}`) and then lays out cover, declaration, abstracts, ToC, and正文。
  - Includes examples for figures (including subfigures via `subcaption`) and tables.

- Assets
  - `assets/` contains `logo.png` (used by the cover by default through the class macro default path `assets/logo.png`).
  - `fonts/` contains project-specific CJK font files; the class checks for `fonts/Simsun.ttc` and otherwise falls back to system font names.

## Where to make common changes

### Cover / declaration / abstract formatting
Edit [shnuthesis.cls](shnuthesis.cls) and adjust the corresponding macros/environments:
- Cover: `\makecover` (title page)
- Declaration: `\makedeclaration`
- Chinese abstract / keywords: `cnabstract`, `cnkeywords`
- English abstract / keywords: `enabstract`, `enkeywords`

### Page geometry, headers/footers
- [shnuthesis.cls](shnuthesis.cls): `\geometry{...}` and the `fancyhdr` configuration.

### ToC appearance
- [shnuthesis.cls](shnuthesis.cls): the redefinition around `\tableofcontents` hook and the `tocloft` font/spacing settings.

### Placeholder boxes and figures
- [shnuthesis.cls](shnuthesis.cls): `\placeholder` macro.
- [thesis-template.tex](thesis-template.tex): figure examples and `\ref`/`\label` usage.

## LaTeX notes specific to this repo

- The class sets `\setlength{\baselineskip}{20pt}` and controls paragraph indentation/spacing, so if line spacing changes unexpectedly, check the class first.
- Fonts are resolved by existence checks in `fonts/` and then by system font names; if compilation fails due to missing fonts, adjust the fallback font names in [shnuthesis.cls](shnuthesis.cls).
