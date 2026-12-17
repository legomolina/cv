/**
 * Google Apps Script web app that stores the private CV PDFs (with phone number) in Drive.
 *
 * Deployed as a web app that executes as its owner, so it writes to the owner's
 * personal Drive without service accounts or OAuth tokens in CI.
 *
 * Request (POST, JSON):
 *   { "token": "<UPLOAD_TOKEN>", "files": [{ "name": "name-surname-cv-es.pdf", "data": "<base64>" }] }
 * Response (JSON):
 *   { "ok": true, "files": [{ "name": "...", "id": "...", "url": "..." }] }  or  { "ok": false, "error": "..." }
 *
 * Script properties (Project Settings → Script properties):
 *   UPLOAD_TOKEN  required: shared secret, same value as the DRIVE_UPLOAD_TOKEN GitHub secret
 *   FOLDER_PATH   optional: target folder from My Drive root, default "CV"
 *
 * Setup steps: see README.md in this folder.
 */

const DEFAULT_FOLDER_PATH = 'CV';
// Only plain PDF names are accepted, so a request can never touch other files.
const NAME_PATTERN = /^[A-Za-z0-9._-]+\.pdf$/;
const MAX_FILES = 4;

function doPost(e) {
  try {
    const props = PropertiesService.getScriptProperties();
    const expected = props.getProperty('UPLOAD_TOKEN');
    if (!expected) return reply_({ ok: false, error: 'UPLOAD_TOKEN is not configured' });

    const body = JSON.parse((e && e.postData && e.postData.contents) || '{}');
    if (!safeEquals_(String(body.token || ''), expected)) {
      return reply_({ ok: false, error: 'unauthorized' });
    }

    const files = Array.isArray(body.files) ? body.files : [];
    if (files.length === 0 || files.length > MAX_FILES) {
      return reply_({ ok: false, error: 'expected 1 to ' + MAX_FILES + ' files' });
    }

    const folder = resolveFolder_(props.getProperty('FOLDER_PATH') || DEFAULT_FOLDER_PATH);
    const saved = files.map(function (file) {
      if (!NAME_PATTERN.test(String(file.name || ''))) {
        throw new Error('invalid file name: ' + file.name);
      }
      const bytes = Utilities.base64Decode(String(file.data || ''));
      const blob = Utilities.newBlob(bytes, 'application/pdf', file.name);
      return upsert_(folder, blob);
    });

    return reply_({ ok: true, files: saved });
  } catch (err) {
    return reply_({ ok: false, error: String(err && err.message ? err.message : err) });
  }
}

// Replaces the content of an existing file (keeping its id, so shared links stay valid)
// or creates it when missing.
function upsert_(folder, blob) {
  const existing = folder.getFilesByName(blob.getName());
  let file;
  if (existing.hasNext()) {
    const id = existing.next().getId();
    Drive.Files.update({}, id, blob); // Advanced Drive service (v3)
    file = DriveApp.getFileById(id);
  } else {
    file = folder.createFile(blob);
  }
  return { name: file.getName(), id: file.getId(), url: file.getUrl() };
}

// Walks a path like "CV" or "documents/CV" from My Drive root, creating missing folders.
// Folder names are matched case-insensitively.
function resolveFolder_(path) {
  let folder = DriveApp.getRootFolder();
  path.split('/').filter(String).forEach(function (part) {
    const wanted = part.toLowerCase();
    let match = null;
    const children = folder.getFolders();
    while (children.hasNext() && !match) {
      const child = children.next();
      if (child.getName().toLowerCase() === wanted) match = child;
    }
    folder = match || folder.createFolder(part);
  });
  return folder;
}

// Constant-time comparison, so response timing does not leak the token.
function safeEquals_(a, b) {
  if (a.length !== b.length) return false;
  let diff = 0;
  for (let i = 0; i < a.length; i++) diff |= a.charCodeAt(i) ^ b.charCodeAt(i);
  return diff === 0;
}

function reply_(obj) {
  return ContentService.createTextOutput(JSON.stringify(obj)).setMimeType(ContentService.MimeType.JSON);
}
