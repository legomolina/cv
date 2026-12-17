---
name: release
description: Tag and push a new CV release (vYYYY.MM[.N]) so CI builds and publishes the PDFs.
disable-model-invocation: true
argument-hint: "[tag]  (optional; defaults to the next vYYYY.MM[.N])"
---

Pushing a tag is what publishes the CV: the release workflow builds both PDFs, stamps the tag into the footer and attaches them to a GitHub Release.

## Tag format

`vYYYY.MM` for the first release of a month (`v2026.12`), then `vYYYY.MM.1`, `vYYYY.MM.2`… for later ones in the same month. A tag passed as argument wins, as long as it matches `^v\d{4}\.\d{2}(\.\d+)?$` and does not exist yet.

## Steps

1. **Preflight.** Run `git fetch --tags origin`. Each must hold, else stop and report which one failed:
   - the current branch is `main`;
   - `git status --porcelain` is empty;
   - `main` matches `origin/main` (`git rev-parse main origin/main` gives the same hash).
2. **Build.** `make clean && make` compiles both PDFs without errors or warnings.
3. **Pick the tag.** List this month's tags with `git tag -l "v$(date +%Y.%m)*"`: none means `vYYYY.MM`; otherwise one past the highest suffix (`vYYYY.MM` counts as 0).
4. **Summarise.** Show the tag, the previous tag (`git describe --tags --abbrev=0`, if any) and `git log --oneline <previous>..HEAD` (all of `HEAD` when there is no previous tag). An empty log means nothing changed: say so and stop.
5. **Confirm.** Ask the owner to approve this exact tag; pushing it publishes the release.
6. **Tag and push.**
   ```sh
   git tag -a <tag> -m "CV <tag>"
   git push origin <tag>
   ```
7. **Report.** Give the tag and the release URL (`gh repo view --json url -q .url` + `/releases/tag/<tag>`). If `gh` is available, `gh run list --workflow release.yml --limit 1` shows the build it started; `gh run watch <id>` follows it. A failing *Build private PDFs and upload to Drive* step means the release is out but the Drive copy is stale: point to `drive-upload/README.md`.

Done means: the tag exists on `origin` (`git ls-remote --tags origin <tag>` returns it).
