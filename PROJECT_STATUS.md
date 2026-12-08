# Project status

Checkpoint: 2026-12-08. Development only, not a release.

| Stage | Status |
| --- | --- |
| S1 | Public upstream fork created; official stable tag, SHA and remote baseline branch verified; initial license inventory prepared; commercial release blocked by Source First License 1.1 packages. |
| S2 | First local source pass implemented (web logo, metadata, translations, ordinary email templates, initial about/support). Static checks passed; no full build or visual acceptance. See docs/saveium/branding-first-pass.md. |
| S3 | Pending independent mobile identity and native integration checks. |
| S4 | Pending isolated server image build and Android APK. |
| S5 | Pending iOS source changes and macOS/Xcode/Apple Developer provisioning. |
| S6-S8 | Not started. |

The initial local checkout has 3,586 tracked entries and 11,480 ancestor commits. The working Immich installation and its data were not accessed.

Tooling observed locally: Linux x86_64, Node 24.22.3, pnpm 11.25.0, Java 21.0.13; upstream pins Node 24.22.1, pnpm 12.15.0, Flutter 3.47.2, Java 21.0.2 and Rust 1.98.0. Docker, Flutter and Xcode were not present in the environment. Pinned pnpm 12.15.0 was obtained via Corepack. JS dependencies installed (1,551 added). Web build was interrupted on discovering the restricted third-party dependencies; no final server or mobile artifacts were created.

Initial issues: write access via the GitHub App to the newly created fork must be enabled; baseline branch exists and points to the exact selected SHA. Project-specific commits and PR remain local/pending write access. Third-party notices and model-level permissions require verification before distribution. Product identity availability has not been verified in app store developer portals. No releases or store publications.

Commercial build gate: NO-GO for the unmodified v3.4.2 dependency graph. See THIRD_PARTY_NOTICES.md for affected packages and the alternative source baseline. No FUTO binaries or package sources are to be included in Saveium artifacts.

## 2026-12-08 — license separation and S2 continuation

FUTO Backups removed physically, clean lockfile and dependency installation verified, server/web compiled, 133 affected server tests passing (see `docs/saveium/futo-removal-verification.md`). Draft PR #5 establishes the baseline and #6 isolates the removal. The remaining commercial distribution clearance, isolated container/restore and mobile test gates are open. Update checks and download links are being scoped to this repository. No deployment, publication or infrastructure changes.

## 2026-12-08 — S3 mobile source pass

Android/iOS independent application IDs, OAuth callback, launcher and in-app identity, version channel and signing configuration prepared. See `docs/saveium/mobile-build.md` and static check. No mobile build/install has been completed: SDK/runtime environment and signing are outstanding. Actual photo backup/sync and isolated restore are release acceptance gates. Upstream native passkey association deliberately not reused; upstream v3.4.2 globally disables passkeys, retained.

Final source-pass verification: server/web builds pass; 309 targeted unit tests pass, one skipped; static mobile identity/resources check passes; 2,420 dependency license/notice files show no Source First/FUTO Backups matches. Draft PRs #5 (S1), #6 (FUTO separation), #7 (S2 identity/update channel), #8 (Android/iOS identity). All remain unmerged; deployment, APK/IPA, test-device acceptance and final distribution clearance are blocked pending isolated build/runtime environments and licensing review.
