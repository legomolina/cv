# AGENTS.md

Cristian Molina's CV, written in [Typst](https://typst.app) and built into PDFs in Spanish and English.

## Layout

- `template.typ`: all design (page, fonts, header, section titles, footer, `job`).
- `cv-es.typ`, `cv-en.typ`: content only, one file per language.
- `fonts/`: Open Sans (OFL), the only fonts the build uses.
- `Makefile`: build and live preview; read it for the exact commands.
- `.github/workflows/release.yml`: on a tag, builds the public PDFs into a GitHub Release, then the private ones (with phone) into Google Drive.
- `drive-upload/`: the Apps Script web app that receives the private PDFs; its deployed copy in Google is updated by hand (see its README).

## Rules

- **Mirror every content change** in both `cv-es.typ` and `cv-en.typ`; the two files have the same sections, jobs and bullets, in the same order.
- **Facts come from the owner.** Write only claims the owner has stated (roles, dates, figures, courses); when a detail is missing, ask.
- **The phone number stays out of the repo** (it is public): it exists only as the optional `phone` input (`make PHONE="…"`, the `PHONE` secret in CI), and the history must never contain it. PDFs built with it go only to Drive: never to a release, an artifact or a log.
- **Keep employers' internal names out**: describe internal repositories, services and clients generically ("a new repository").
- **Design lives in `template.typ`**; content files call its functions and hold no styling.
- **Compile with `--font-path fonts --ignore-system-fonts`** (the Makefile does), so local and CI builds look identical.
- **The footer revision comes from inputs**: `--input revision=… --input date=…`. CI passes the release tag; locally `make` uses `git describe`.
- **Write code comments, commit messages and docs in English.**
- **`references/` is private** source material (old CVs, notes): read it for context; it stays out of git.
- **Commit only when the owner asks.**
- **Releases are tags** (`vYYYY.MM[.N]`), cut with the `/release` skill; CI turns each tag into a GitHub Release with both PDFs.

## Style of the content

- Spanish dates: `nov. 2023 – actualidad`; English: `Nov 2023 – Present`.
- Spanish bullets use the nominal style ("Creación de…", "Liderazgo de…"); English bullets start with a past-tense verb ("Built…", "Led…").
- The CV fits in two A4 pages.

## Verifying a change

Done means: `make` compiles both PDFs without warnings, and a rendered PNG of each touched page has been looked at:

```sh
typst compile --font-path fonts --ignore-system-fonts --ppi 80 cv-es.typ "/tmp/cv-es-{p}.png"
```
