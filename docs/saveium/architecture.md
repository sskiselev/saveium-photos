# Baseline architecture (Immich v3.4.2)

| Area              | Source and interfaces                                                                     | Build metadata                                                                                                  |
| ----------------- | ----------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------- |
| Server            | `server/`, NestJS/TypeScript, PostgreSQL, Valkey, workers, REST/OpenAPI and WebSocket     | `server/Dockerfile`, root pnpm lock and mise configuration.                                                     |
| Web               | `web/`, SvelteKit, Tailwind, `@immich/ui` external dependency, `@immich/sdk`              | Built into server image; `web/package.json`, `pnpm-lock.yaml`.                                                  |
| ML                | `machine-learning/`, Python/FastAPI, ONNX-based inference                                 | CPU and accelerator Docker stages; uv lock and model package revision.                                          |
| Mobile            | `mobile/`, Flutter/Dart, Android Kotlin/Gradle, iOS Swift/Xcode, widgets/share extensions | Flutter 3.47.2, Java 21.0.2, Rust 1.98.0, pubspec lock, Podfile lock, generated Dart SDK and platform bindings. |
| Native core       | `native/`, Rust, native FFI                                                               | Cargo lock and native build scripts.                                                                            |
| Shared interfaces | `open-api/`, `packages/sdk`, plugin SDK/core                                              | Preserve contracts and migrations.                                                                              |
| Tests             | `server/src/**/*.spec.ts`, web tests, mobile tests, `e2e/`                                | E2E assets submodule points to official immich-app/test-assets.                                                 |
| Deployment        | `docker/docker-compose.yml`, `server/Dockerfile`, `machine-learning/Dockerfile`           | Baseline compose uses PostgreSQL 14 with VectorChord/pgvectors and Valkey 9, pinned digests.                    |

## Branding and identity boundaries

The web UI Logo component is supplied by the separately versioned @immich/ui dependency. Use a local Saveium component rather than changing the dependency package or all its internal identifiers. Reuse site-approved branding assets, not unrelated imagery. Keep technical names/packages, API, database schemas and cryptography unless a concrete change is necessary.

Platform identities: Android applicationId and iOS Release bundle ID are planned as `com.saveium.photos`; group `group.com.saveium.photos`. Android Kotlin namespace may stay upstream. Audit URL schemes, app links, callback URLs, widget/extension IDs, task scheduler IDs, certificate labels and group-based stores together. Apple team IDs and store provisioning unavailable until confirmed; no upstream signing identity may be reused.

## Critical channel/identity risks

- Upstream version checks, APK download links, web update notices and OAuth/links use upstream services in the baseline. Do not present upstream artifacts as Saveium releases. Disable or redirect product update checks with verified product release provenance before release.
- FUTO Backups has external UI/services in this baseline. Preserve local backup functionality, review third-party terms and optional service behavior independently. No compulsory external account/service.
- Upstream passkey RP ID and asset association require an independently controlled domain and signing fingerprints; do not claim cross-app authentication support until tested.
- Upstream purchase/key, supporter and licensing screens refer to upstream project, not Saveium; do not relabel an upstream financial transaction or activation as ours.
- Upstream workflows include publisher keys, store credentials, self-hosted runners and deployment paths. Do not run these unchanged under Saveium. Establish fork-specific read-only CI, then isolated artifact builds without publishing or upstream credentials.

A build must use exact toolchain versions and locked dependencies. No runtime tests have yet taken place.
