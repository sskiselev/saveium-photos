# S3 — Saveium Photos mobile application identity and build gates

Retained Immich v3.4.2 application and native core. The first mobile source pass changes product identity, appearance, download channels and OAuth return URI, not album/asset sync, background upload, media playback, peer server connection or certificate validation.

| Item                   | Android                                                    | iOS                                                                        |
| ---------------------- | ---------------------------------------------------------- | -------------------------------------------------------------------------- |
| Product                | Saveium Photos                                             | Saveium Photos                                                             |
| Release identity       | com.saveium.photos                                         | com.saveium.photos                                                         |
| Development identity   | .debug / .pr suffixes                                      | .debug / .profile suffixes                                                 |
| Independent URL scheme | saveiumphotos://                                           | saveiumphotos://                                                           |
| OAuth redirect         | com.saveium.photos:///oauth-callback                       | com.saveium.photos:///oauth-callback                                       |
| App group              | n/a                                                        | group.com.saveium.photos                                                   |
| Distribution           | Own GitHub releases when approved; no upstream store links | Own GitHub releases/info; App Store publication requires separate approval |

The chosen identifier is provisional until developer-account availability is verified; no Apple team, store identity, signing secret or store key from upstream is reused. Keep developer-specific Signing.local.xcconfig and keystores out of Git. The app must use the operator's own compatible server address; for OAuth providers, register the new redirect URI. For any server-dependent links, configure the external server URL; the server's fallback is localhost, not an upstream redirector. No changes were made to the user's existing installation.

Reused the approved Saveium logo (source asset from Saveium website, also retained in the web client). Android adaptive/legacy launcher, splash/notification graphics and iOS app icon/launch assets are replaced. Product theme accent follows #2F74BB. Existing internal technical namespaces and upstream notices are retained. The app license screen links the independent source repository and identifies Immich as the original project.

Native passkeys/app links require an independently verified domain with correct Android signing fingerprints and Apple associated-domain entitlements. Until verified, native passkeys fail closed and the old upstream association is removed. Upstream v3.4.2 already disables passkeys in getConfig; this default is preserved. Password and OAuth flows remain available. No certificate checks are disabled.

## Isolated build instructions (not executed here)

Use the pinned root/mobile mise toolchain (Flutter 3.47.2, Java 21.0.2, Rust 1.98.0), current lockfiles, Android SDK/NDK or Xcode and CocoaPods as upstream requires. In a clean checkout of this S3 branch:

1. Run `python3 docs/saveium/check-mobile-identity.py` from repository root.
2. Install the pinned tools. Review the inherited mise tasks before trusting them. In mobile, run `mise run install:ci` then `mise run codegen` (includes generation of the Dart OpenAPI client, native FFI, Drift, Pigeon and translations from the pinned source).
3. From mobile, run `flutter analyze` and `flutter test`. Build an isolated Android test APK with `flutter build apk --debug`; install only on an emulator or test device using `adb install build/app/outputs/flutter-apk/app-debug.apk`. Debug-signed APK is not distributable as a commercial release or upgrade channel.
4. On macOS with Xcode, run `flutter build ios --simulator --debug --no-codesign` for simulator validation; physical devices require provisioning, a Saveium Apple team ID and matching App Group capabilities.
5. Connect both clients to an isolated Saveium test server with synthetic photos/videos. Verify sign-in, protocol/TLS handling, initial upload and background incremental upload, deduplication, viewing, shared albums, local DB backup and restoration from independently backed-up DB and media directories, and upgrade with retained data.

The current Linux execution environment contains Java but lacks Flutter/Dart, Android SDK/ADB, Rust/Cargo, mise, Docker/Podman and Xcode. Android/iOS builds, installations, device testing, complete platform dependency inventory, signed release artifacts, and the isolated end-to-end backup/restore test remain open. No commercial release is claimed. GitHub Actions on this fork must be configured with reviewed, isolated read-only workflows (not the inherited upstream publisher/store/self-hosted workflows); do not globally enable or trigger upstream release tasks.

## Test evidence

The static identity/resource check passed. The S3 server/web application compilation passed, as did the targeted 12-file server suite (309 passed, one skipped). See `futo-removal-verification.md` for the precise scope. This is not a mobile build or runtime acceptance result.

The independent validation workflow `.github/workflows/saveium-validation.yml` runs for S3 pull requests targeting the Saveium branding branch and can also be requested manually. It uses standard GitHub-hosted runners and read-only content permission. It checks the FUTO dependency gate before any Android debug or unsigned iOS simulator build. It does not publish binaries, use store credentials, or deploy infrastructure. The inherited mobile analysis uses the free Dart analyzer and formatter instead of the upstream paid DCM check. Upstream store, documentation deployment, automatic PR closing and PR label jobs are guarded in this branch; their default/base-branch workflow versions remain unchanged until reviewed separately.

CI remediation: the first S3 run exposed formatting mismatches, an OpenAPI end-of-file mismatch, one stale E2E expected URL and five stale web test logo selectors. These are corrected in source. The two other web detail-panel cases passed on retry; no product behavior was changed for a transient failure. The first run passed 400 server/CLI E2E checks (one failed due to the expected URL, three skipped), both web E2E architectures, medium server tests and local backup/restore maintenance cases. New mobile CI results and the final platform license inventory remain required before release.

The OpenAPI compatibility job compares the revision against the actual, immutable PR base SHA rather than the unrelated original fork default branch. This retains API regression protection while respecting the pinned v3.4.2 baseline.

The mobile restricted-component gate checks both Flutter lockfiles, Cargo.lock and Podfile.lock. On the clean mobile runner it also scans the installed Dart/Flutter package graph and top-level license/notice files, retaining the original notices. It reports missing metadata separately; complete Gradle, native, Pod and final binary dependency/license review remains open.

The first remediation run passed isolated server/web builds, targeted server tests, docs compilation, both generated OpenAPI clients and web medium tests. Full server unit execution identified four email render failures; restoring an empty React Email `Head` (no remote fonts/logo) fixed all five email repository tests locally. The Dart analyzer passed but its formatter reported two files, corrected in this revision. CI confirmation of the subsequent revision is required.

Android-first decision (2026-12-08): PR validation automatically builds Android only; unsigned iOS simulator validation remains opt-in via manual dispatch, to be resumed after Android acceptance. No iOS identity or source changes were reverted. A mobile unit test used the original branding image as a geometry fixture; replace it with a synthetic 2048 × 512 test-only PNG and preserve the cover-decoding requirement (1280 × 320), without changing the decoding implementation.

First Android debug compilation: GitHub Actions run 48136247876, job 147726354132, revision 887a8f09e2b7b6c7f26787757745820eab8ee795 successfully produced `build/app/outputs/flutter-apk/app-debug.apk` (Gradle assembleDebug). No binary was uploaded. The Android-only workflow now additionally checks the actual APK signature, SHA-256, debug package identity, app label, Gradle runtime dependency resolution, and archive entry names. This is a restricted-component check, not a complete license clearance or device acceptance.

Android validation run 48139791442: source gate, mobile image regression and APK compilation succeeded. The APK signature verified with Android Signature Scheme v2 and the package was `com.saveium.photos.debug` (3.4.2-DEBUG); the identity gate then failed because the upstream debug manifest overrode the launcher label with `Immich-Debug`. The debug-specific override is removed so both variants inherit the Saveium `app_name`, and the static gate now rejects inconsistent overrides. Full build/dependency verification remains required before distributing the APK.

Android validation run 48144510106 (job 147755640014, revision a33e7cb190852b8943cb0e02c425ee5d1faef4e6) passed the source gate, Android analysis, targeted tests, APK build, signature verification, package and launcher label check, resolved Gradle runtime check, and APK inventory check. The runner did not retain the APK. For the requested internal Android device test, a temporary public recipient certificate permits retaining only an authenticated encrypted debug APK and its SHA-256 checksum for three days on the isolated PR runner. The private key remains outside the repository. This is solely a private QA transfer; there is no public APK, store upload, production signing, or commercial-release clearance. Remove the temporary transfer step after the QA handoff.
