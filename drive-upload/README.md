# Drive upload (Google Apps Script)

The public release has no phone number. The version with it is built in CI and stored in a private Google Drive folder (`CV` at the root of My Drive by default) through this Apps Script web app, which runs as the Drive owner: no service account and no OAuth token stored in GitHub.

Each release replaces the content of `cristian-molina-cv-es.pdf` and `cristian-molina-cv-en.pdf` in that folder, keeping their Drive ids, so links shared from Drive keep pointing to the latest version.

`Code.gs` and `appsscript.json` are the source of truth; the deployed copy lives in Google and must be updated by hand when they change.

## One-time setup

1. **Create the project.** Go to [script.google.com](https://script.google.com) → *New project*, name it `cv-drive-upload`.
2. **Paste the code.**
   - Replace the contents of `Code.gs` with [`Code.gs`](Code.gs).
   - *Project Settings* → enable *Show "appsscript.json" manifest file in editor*, then replace its contents with [`appsscript.json`](appsscript.json). This enables the Drive advanced service (v3) and sets the web app to run as you.
3. **Set the token.** Generate a random token locally:
   ```sh
   openssl rand -hex 32
   ```
   *Project Settings* → *Script properties* → add `UPLOAD_TOKEN` with that value. Optionally add `FOLDER_PATH` (default `CV`; a path such as `documents/CV` also works; case-insensitive, created if missing).
4. **Deploy.** *Deploy* → *New deployment* → type *Web app* → *Execute as: Me*, *Who has access: Anyone* → *Deploy*. Authorize the Drive access when asked (as an unverified personal app: *Advanced* → *Go to cv-drive-upload*). Copy the web app URL (`https://script.google.com/macros/s/…/exec`).
5. **Add the GitHub secrets** (*Settings* → *Secrets and variables* → *Actions* → *New repository secret*), or with `gh`:
   ```sh
   gh secret set PHONE               # e.g. +34 600 000 000
   gh secret set DRIVE_UPLOAD_URL    # the web app URL
   gh secret set DRIVE_UPLOAD_TOKEN  # the same token as UPLOAD_TOKEN
   ```
   Without all three, the workflow publishes the public release and skips Drive.

## Updating the script

After changing `Code.gs` or `appsscript.json`, paste them again and use *Deploy* → *Manage deployments* → edit → *Version: New version*. Editing the existing deployment keeps the same URL, so the secret stays valid.

## Testing

```sh
make PHONE="+34 600 000 000"
jq -n --arg token "$TOKEN" --arg es "$(base64 -i out/cristian-molina-cv-es-phone.pdf)" \
  '{token: $token, files: [{name: "cristian-molina-cv-es.pdf", data: $es}]}' |
  curl -sS -L -H "Content-Type: application/json" --data @- "$URL" | jq
```

## Security

- The URL is public, but every request needs the token, and the script only writes `*.pdf` files inside the configured folder.
- A leaked token lets someone replace those PDFs, nothing else: rotate it by changing `UPLOAD_TOKEN` and the GitHub secret.
- GitHub masks the secrets in logs, and the workflow logs only file names, never Drive URLs.
