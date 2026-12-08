# FUTO separation — verification, 2026-12-08

Base: Immich v3.4.2 (b6b4b80df113656bfa4872cab31c7319e89438a9).
Checked the source tree, server and web build manifests, regenerated pnpm 12.15.0 lockfile, clean installed workspace tree, and locally built server/web output (the latter includes the first Saveium branding pass).

| Check | Result |
| --- | --- |
| Direct and transitive lockfile entries for `@futo-org/*`, orchestrator, restic-wrapper | None |
| Clean frozen-lockfile installation | Pass |
| Installed manifest scan | 2,480 distinct package/version/license observations, zero FUTO/Source First/noncommercial matches; 14 missing license metadata |
| TypeScript SDK and plugin SDK builds | Pass |
| Nest server and Vite web builds | Pass |
| Server tests (database backup, maintenance worker, storage, server info/features, system config) | 133/133 pass |
| Scan of compiled server and web output for FUTO packages, Restic proxy, Yucca service, and cloud endpoints | No executable FUTO integration; one historic schema-ignore prefix in database.repository.js |
| Root AGPL and original notices | Preserved |
| Container build and complete artifact SBOM | Not run: Docker not available |
| Database backup/restore and mobile upload end-to-end | Not run: isolated PostgreSQL/Valkey runtime and mobile SDK/device required |

Build warnings: SvelteKit configuration deprecations, overwritten paths warning, large chunks, and unresolved justified-layout-wasm asset (upstream native WASM build prerequisite). Do not treat successful application compilation as a validated release image. The original source and dependency notices must accompany release artifacts; complete model and platform dependency review remains mandatory.

Local database backups (SQL dumps) and the original media/library backup procedures remain. The FUTO-only rollback API is removed and old rollback state is not executed. No legacy database tables or data are deleted by this change; the historic ignore-prefix avoids accidentally adopting or deleting legacy FUTO tables during upstream schema generation.

No production data, deployment, server, or infrastructure was touched.
