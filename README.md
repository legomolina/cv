# CV — Cristian Molina

My CV as code: written in [Typst](https://typst.app), compiled to PDF in Spanish and English.

**Download the latest version from [Releases](../../releases/latest).**

## Structure

| Path | Contents |
| --- | --- |
| `template.typ` | Design: page, typography, header, sections, footer |
| `cv-es.typ` | Content in Spanish |
| `cv-en.typ` | Content in English |
| `fonts/` | Open Sans, bundled so every build looks the same |
| `Makefile` | Build and live preview |
| `.github/workflows/release.yml` | Release on tag, private copy to Drive |
| `drive-upload/` | Apps Script that stores the private copy in Drive |

## Building locally

Requires [Typst](https://github.com/typst/typst) (`brew install typst`) and `make`.

```sh
make            # builds out/cristian-molina-cv-es.pdf and out/cristian-molina-cv-en.pdf
make watch-es   # rebuilds the Spanish PDF on every save (also: watch-en)
make clean      # removes out/
```

To include a phone number (kept out of the repo on purpose), pass it at build time: `make PHONE="+34 600 000 000"`.

The footer shows the revision and build date. Locally it comes from `git describe`; override it with `make REVISION=v2026.12`.

### Editor

In VS Code, install the [Tinymist Typst](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) extension (recommended by this repo) for live preview, completion and diagnostics. `.vscode/settings.json` points it at the bundled fonts.

## Releasing

Pushing a tag `vYYYY.MM` (or `vYYYY.MM.N` for a second release in the same month) builds both PDFs in GitHub Actions and publishes them as a GitHub Release. With Claude Code, `/release` checks the tree, builds, picks the next tag and pushes it after confirmation.

The release PDFs have no phone number. If the `PHONE`, `DRIVE_UPLOAD_URL` and `DRIVE_UPLOAD_TOKEN` secrets are set, the workflow also builds a version with it and stores it in a private Google Drive folder: see [drive-upload/README.md](drive-upload/README.md). To rebuild an existing tag, run the workflow by hand (*Actions* → *Release* → *Run workflow*).

## License

The template and build files are MIT-licensed; the CV content is not. See [LICENSE](LICENSE).
