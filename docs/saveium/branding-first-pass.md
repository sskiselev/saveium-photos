# S2 first branding pass — not release-ready

## Implemented

- Local SaveiumLogo component used on auth, onboarding, navigation, shared album/photo, error and upload-overlay surfaces.
- Approved site logo source: Saveium site's deployed logo asset, Git blob `ad77882834cc3b4505b55ae6e34a2e048c606650`. Derived platform-sized raster icons; no new brand was invented. The public fork must only include brand artwork approved for source distribution.
- PWA manifest, favicon, initial HTML loading image, product document titles and targeted translation values; source keys and technical names unchanged.
- Light theme accent aligned with existing site primary `oklch(0.55 0.13 252)`; dark theme remains upstream pending visual acceptance.
- Product support/source references and about attribution. Upstream version is explicitly identified as upstream compatibility rather than a Saveium release.
- Branded ordinary notification/invitation/test email layout and subject lines; remove remote original store badges from ordinary product emails. Keep the separately identified upstream licensing email and purchase flow untouched.
- No changes to database schemas, API, background/photo handling, cryptography, or production infrastructure.

## Evidence

- All 89 upstream i18n JSON files parsed successfully after the targeted edits.
- Manifest product name and sizes (192×192, 512×512) and apple-touch icon (180×180), local mark (512×512) checked.
- Root LICENSE, CLI LICENSE, native NOTICES and mobile non-pub license notices unchanged.
- Git whitespace check passed.
- Pinned pnpm 12.15.0 dependency install completed; upstream SDK/plugin SDK compilation ran; web build completed SSR phase and was manually interrupted during client phase immediately after discovering Source First License 1.1 dependencies. No complete build asserted or distributed. Do not retry under this dependency graph.

## Remaining

- Resolve noncommercial FUTO dependency graph and verify root/local backup and restore remain available; then run actual frontend and server builds, unit/functional tests and visual acceptance.
- Independent product version/update/download feed, with no misleading upstream upgrade suggestions; APK link and Obtainium config still reference upstream and must not be used as product updates.
- Full audit of upstream-only purchase, FUTO screens, help links, feature marketing graphics, fonts and other branding surfaces, including rights for Saveium marks in distributed source.
- S3 native identity and mobile assets not yet changed. No signed APK/AAB or iOS build, no app store IDs claimed or registered.
- Source-only checkpoint is not a production or commercial distribution approval.

Independent update channel: the version check queries only the public releases list of this Saveium repository (GitHub API). Only published semantic-version tags qualify; stable excludes prereleases and an empty list is not an update. Cached upstream version announcements are ignored. Web About, download and update links are scoped to this repository. No release or store publication has occurred.
