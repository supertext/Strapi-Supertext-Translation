# Changelog

## Unreleased

- Version reports and the ping answer name the plugin by its slug, `strapi-supertext-translation`: the GitHub repository name in lower case, the identifier Supertext uses for it everywhere (admin plane, platform-api, Plugin Health). It sent `Strapi-Supertext-Translation` before; Plugin Health maps the old name, so the installation keeps its history. Requests to the Supertext API keep their User-Agent.
- Tested with Strapi 5.67.0 (the demo moved from 5.63.0 to 5.67.0; development setup on `@strapi/design-system` and `@strapi/icons` 2.6.0, as Strapi 5.67 uses).
- Security: the development setup and the demo also force the fixed versions of `ws` (8.23.1), `tar` 7 (7.5.24), `dompurify` (3.5.1), `minimatch` 11 (11.0.12), `axios` (1.23.0), `semver` 7 (7.8.6) and `postcss-selector-parser` 7 (7.2.1) that Strapi pins to vulnerable releases (npm `overrides`). No change to the plugin itself.
- Updated `node-html-parser` to 9.0.22 (was 9.0.7).

## 1.1.0 — 2026-11-26

- Added: Indonesian, Romanian, Thai and Vietnamese (`id`, `ro`, `th`, `vi`) can be chosen as Supertext languages, all with formal and informal address (Supertext SDK 0.7.0).
- Added: *Send configuration to Supertext* on *Settings → Supertext* (administrators): sends the installed Strapi plugins and the language mapping to Supertext support in one report (Supertext Plugin Health 0.4.0). Nothing is sent while version reports are off.
- Changed: the docs screenshots show real Supertext translations: CI takes them with the live API (secret `SUPERTEXT_API_KEY`); the stand-in API translates only without the key. Version reports still go to the stand-in.
- Tested with Strapi 5.63.0 (the demo moved from 5.61.0 to 5.63.0; development setup on `@strapi/design-system` and `@strapi/icons` 2.3.1, as Strapi 5.62 and 5.63 ship them). The demo now runs on Node.js 26, the current LTS version (was 22).

## 1.0.0 — 2026-11-10

First stable release. Every plugin release is now tested end to end against the live Supertext API (`.github/workflows/e2e.yml`).

- Removed: support for Node.js 20 (end of life since 30 April 2026). The plugin now needs Node.js 22 or newer (`engines`), like current Strapi 5; CI tests Node 22, 24 and 26.
- Security: the development setup and the demo force the fixed versions of `zod` 4 (4.6.7) and `nodemailer` (10.4) that Strapi pins to vulnerable releases (npm `overrides`), and take the fixed `fast-uri` and `follow-redirects`. No change to the plugin itself.
- Tested with Strapi 5.61 (the demo moved from 5.59.0 to 5.61.0).
- Docs: a short demo movie at the top of the README (`docs/images/demo.gif`): an editor translates the sample article into German and French and opens the German draft. Recorded from the demo against the stand-in with `npm run docs:movie`. The MP4 version (not committed) has an English voice-over (Piper voice “alba”, CC BY 4.0; `pip install piper-tts`, `MOVIE_VOICE=0` for none).
- Docs: an install and configuration movie (MP4 with voice-over, not committed), recorded with `npm run docs:movie:install`: the install commands from the installation guide, then *Settings → Supertext → Translation* (key check, language mapping) as an administrator.
- Added: the Supertext support form is linked in the README, the user guide and GitHub's "New issue" page.
- Added: support for Node.js 26, tested in CI next to Node 20, 22 and 24. Tested with Strapi 5.59 (the demo runs 5.59.0).
- Added: **Translation review** on/off per locale (*Settings → Supertext → Translation → Languages*, a checkbox in each locale's row, off by default): translations into a locale with *Translation review* ticked go through Supertext's review service (Supertext Localization Review), where customers and Supertext linguists correct them on the website with a Chrome extension; corrections come back into Strapi with the next translation, and texts translated before keep their (reviewed) wording. Same API key, billing, languages and messages; other locales keep going directly to Supertext. New option `reviewUrl` (env `SUPERTEXT_REVIEW_URL`; defaults to Supertext's review service; `''` turns review off everywhere) and `locales.<locale>.review` in `config/plugins` as an override. Saved with the language settings in the core store (existing installations start with review off). All four interface languages.
- Changed: requests to Supertext name the plugin's version in the User-Agent (`Strapi-Supertext-Translation/<version>`, before: `strapi-plugin-supertext-translation`).
- Added: Export for translation (XLIFF 1.2 or HTML) and import of translated files; Supertext SDK 0.5.0. In the Supertext panel, *Export for translation* downloads the entry's texts for the ticked languages as an XLIFF file (for translation tools) or an HTML file (one language, e.g. for Supertext's web app); *Import translation* reads the translated file back and saves it like a Supertext translation (draft, slug kept or generated), with a summary of imported, skipped (source changed since the export; optional), untranslated, invalid and missing texts. Same permissions as translating, no API key needed, uploads up to 10 MB, never kept. New admin routes `GET /supertext/export` and `POST /supertext/import`. All new strings in English, German, French and Italian.
- Added: **language combo boxes** under *Settings → Supertext → Translation → Languages*: one select per Strapi locale (source included, one choice serves both directions) with Supertext's target languages as "Name (code)", and Formal/Informal where the chosen language offers it. Saved in Strapi's database (core store), checked against Supertext's list on the server. New admin permissions *Settings → Supertext → Read/Update* (Super Admins have both): *Read* opens the page and *Test connection*, *Update* saves. `locales` in `config/plugins` still works and wins per locale (shown read-only on the page), so existing configurations keep working unchanged. All new strings in English, German, French and Italian.
- Changed: **obvious defaults** (bundled Supertext SDK 0.4.0, commit `6aaad33`): a locale nobody mapped is translated with the SDK's default and the combo box preselects it: `de` → `de-DE`, `en` → `en-US`, `fr` → `fr-FR`, `it` → `it-IT`, `pt` → `pt-PT`, `zh`/`zh-CN` → `zh-Hans`, `zh-TW` → `zh-Hant`, `sr` → `sr-Latn`, `es-ES` → `es`. Locales without a default (`en-IE`, `de-LI`, `gsw`, …) show *— choose —* in red and still fail with *has no Supertext language yet*, which now points to the settings page.
- Changed: `GET /supertext/status` no longer lists the languages; the settings page reads them from the new `GET /supertext/settings`.

- Changed: version reports, the API key check result and the reachability ping now use Supertext Plugin Health 0.1.0 (bundled in `server/src/vendor/supertext-plugin-health`); bundled Supertext SDK updated to 0.3.0 (commit `f7bd414`). No change for sites: settings and stored state stay as they are.
- Added: support for Node.js 24 (the current LTS version), tested in CI next to Node 20 and 22.
- Changed: **languages are no longer guessed.** A Strapi locale that is a Supertext code (`de-CH`, `fr-CH`, `es`, `zh-Hans`, apart from case and `_`/`-`) is used as it is; every other locale needs its Supertext code in the plugin's `locales` setting (`code`, the language mapping, e.g. `de: { code: 'de-CH' }`). The default regions are gone: they were wrong for most languages (Supertext wants `es`, `sl`, `nl` without region and `zh-Hans` instead of `zh-CN`). An unmapped locale gets the message *has no Supertext language yet* and nothing is sent for it; the settings page marks it *Not mapped*. Formal/informal set for a language Supertext offers no tone for (e.g. English) is reported as *no formal or informal tone* instead of being sent, and the settings page warns about it. Both messages in English, German, French and Italian.
- Added: automatic API key check when the key is new or changed, on *Test connection* and when Supertext rejects the key during a translation. The settings page shows the latest result with its time (*the connection works*, *rejected*, *no key*, *Supertext can't be reached*, *error*) in all four languages; *Test connection* now shows it there instead of a notification.
- Added: *Send version information to Supertext* (config option `versionReports`, on by default; `SUPERTEXT_VERSION_REPORTS=0` turns it off too): after an update and when the key check result changes, the plugin sends the site URL, the plugin, Strapi, Node.js and SDK versions, whether a key is set, the key check result and the ping address to Supertext. No content, no API key and no personal data. Shown on the settings page. State is kept in Strapi's core store.
- Added: public ping endpoint `GET /api/supertext/ping` that only echoes Supertext's challenge, so Supertext can check the site is reachable (404 with version reports off).
- Fixed: bundled Supertext SDK 0.2.1 (commit `eeba8fa`): one `code` per locale serves both directions; a mapped locale is sent as a source in its source form (`de-CH` → `de`), so English as the source no longer fails with `en: { code: 'en-US' }`.
- Changed: bundled Supertext SDK 0.2.0 (commit `c66cb4d`, `v1` namespace): the key check, version reports and the API's language list. `POST /supertext/test-connection` returns the key check (`{ ok, check }`) instead of an error for a rejected key; `GET /supertext/status` also lists the locales with their Supertext codes and the reporting state.
- Changed: the connection to Supertext now uses the shared [Supertext SDK](https://github.com/Supertext/Supertext-API-SDK-and-Guide) (TypeScript SDK 0.1.0), bundled into the plugin, so nothing else needs installing. Translation works as before; an unsupported language pair now has its own message (*Supertext does not support this language pair*) in all four languages, and the file at Supertext is also deleted after errors. An unknown language (e.g. `xx-YY`) is now reported as an unsupported language pair too, not as "resource not found" (Supertext answers it with HTTP 404).
- Tested with Strapi 5.57 (development setup and demo moved from 5.56.0, with updated dependencies that fix known vulnerabilities).
- Added: French and Italian interface (and German where it was missing): the panel, settings page and error messages follow the user's Strapi interface language. The demo offers German, French and Italian as interface languages.
- The *No API key* and *Authentication failed* messages now link to both Supertext account signup and API key generation.
- The settings page shows the installed plugin version, linked to its release notes on GitHub.
- The source language is sent without region (`en-US` → `en`, from its `code` setting if there is one), and the settings page shows the code actually sent for each locale.

## 0.1.0 — 2026-10-07

- First version for Strapi 5: **Supertext translation** panel in the Content Manager's edit view to translate the saved entry into one or more locales.
- Translates string, text, Markdown and Blocks fields, including inside components and dynamic zones; copies other localized values and media; skips relations and shared fields.
- One Supertext AI file-translation request per target locale; results saved as drafts; slugs generated for new locales and kept for replaced ones.
- Per-locale Supertext code and politeness, content-type allow-list, permission checks per locale.
- Settings page with configuration overview and connection test.
- Demo Strapi app, Dockerfile and Railway configuration; mock Supertext API for local testing.
- Installation guide, user guide and developer guide.
- The settings page, setup warnings and the *Authentication failed* error now link to Supertext account signup and API key generation (supertext.com → Integrations → API, requires the Admin role); same links in the README and installation guide.
- Fix: translating into several languages at once no longer fails with *Too many requests*: requests that hit Supertext's per-second rate limit are retried automatically.
- Fix: the API key now works whether it is entered with or without the `Supertext-Auth-Key ` prefix Supertext shows it with.
- Docs: screenshots in the user and installation guides, regenerated with `npm run docs:screenshots`.
- Demo: optional `DEMO_ADMIN_*` / `DEMO_EDITOR_*` variables create admin accounts on startup; the Editor role gets all demo locales.
- Demo: `better-sqlite3` is now optional, so the Railway image (PostgreSQL, no build tools) installs cleanly.
