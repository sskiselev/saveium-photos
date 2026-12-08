# S3 — Saveium Photos mobile application identity and build gates

Retained Immich v3.4.2 application and native core. The first mobile source pass changes product identity, appearance, download channels and OAuth return URI, not album/asset sync, background upload, media playback, peer server connection or certificate validation.

| Item | Android | iOS |
| --- | --- | --- |
| Product | Saveium Photos | Saveium Photos |
| Release identity | com.saveium.photos | com.saveium.photos |
| Development identity | .debug / .pr suffixes | .debug / .profile suffixes |
| Independent URL scheme | saveiumphotos:// | saveiumphotos:// |
| OAuth redirect | com.saveium.photos:///oauth-callback | com.saveium.photos:///oauth-callback |
| App group | n/a | group.com.saveium.photos |
| Distribution | Own GitHub releases when approved; no upstream store links | Own GitHub releases/info; App Store publication requires separate approval |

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

A manual-only GitHub Actions validation workflow is prepared at `.github/workflows/saveium-validation.yml`. It pins checkout/mise actions, uses GitHub-hosted runners and read-only content permission, has no store credentials and never publishes APKs. Android debug build is opt-in. The workflow has not been executed: the fork's existing upstream Actions configuration must not be enabled indiscriminately, and the proposed workflow is on a draft branch. Review before enabling/running; no account or repository settings were changed.
