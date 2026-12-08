# Third-party notices — initial inventory (not final distribution clearance)

Saveium Photos is an independently modified software project based on Immich. Copyright and license notices from the upstream project and its dependencies remain applicable. It is not an official Immich or FUTO product.

## Verified in the pinned source tree

| Component | Evidence | Finding |
| --- | --- | --- |
| Immich source | `LICENSE` and `packages/cli/LICENSE` | GNU AGPL v3, unchanged. Both files SHA-256 `a3bad629f67f442b23b5224419e49edafc32e6b9c876b89464f7aafe6091ccde`. |
| Server, web, SDK, CLI, plugin packages | respective package.json | AGPL v3 declared by upstream. |
| Mobile non-pub code | `mobile/lib/utils/licenses.dart` | Preserved upstream notices for aves (BSD-3-Clause) and photo_view (MIT). |
| Rust native core | `native/native_core/NOTICES`, `native/Cargo.lock` | Upstream bundled notices; preserve and compare with final built dependency graph. |
| Server and web JS | `pnpm-lock.yaml` | Pinned dependency graph; collect exact licenses for shipped transitive packages, including separately packaged @immich/ui and @futo-org/backups-orchestrator-ui. |
| Python ML | `machine-learning/uv.lock`, `machine-learning/pyproject.toml` | Pinned Python dependencies. Model catalog library refers to immich-app/ml-models at `a1eeff2c2118d76067efecf4cc4630998eac519a`. Model files require individual source, revision, terms and redistribution review. |
| Mobile | `mobile/pubspec.lock`, Gradle catalog, `mobile/ios/Podfile.lock` | Dart, Android and Apple native libraries; enumerate actual resolved and shipped licenses. |
| Container/runtime | Dockerfiles, base-image digests, compose | Verify OS packages, PostgreSQL/extensions, Valkey, FFmpeg codecs, image source/notice obligations and optional acceleration-specific dependencies. |
| Fonts and artwork | web/mobile assets, font directories and external UI package | Identify licenses and trademark usage; distinguish independently owned Saveium assets from upstream artwork. |

## Distribution gates

Generate SBOMs and complete copyright/license texts from resolved build artifacts; verify each downloaded model's model card and explicit license. Record each artifact's source, revision and complete corresponding source, including applicable build/install scripts, and provide an easily discoverable source link to network users and recipients. Preserve license and attribution; record modifications and dates. Review AGPL and Apple distribution terms separately with qualified counsel. No third-party mark should be used to imply endorsement. Do not treat AGPL as automatic permission to redistribute every dependency/model/logo.

Public repository: https://github.com/sskiselev/saveium-photos . Upstream: https://github.com/immich-app/immich . Final release source link must point to exact shipped revision, not merely a moving repository branch.

## Critical finding: restricted FUTO Backups dependencies

The upstream v3.4.2 server/web dependency graph installs these three exact package versions:

- `@futo-org/backups-orchestrator-api@1.18.1`
- `@futo-org/backups-orchestrator-ui@1.18.1`
- `@futo-org/backups-api-client@1.18.1`

Each package manifest declares **Source First License 1.1**. The first two installed LICENSE files were identical, SHA-256 `8aa9329fd0d377865d12828eda7a94fafbc834b3ae44da60a62525744a5ab050`. The terms limit use/modification and redistribution to noncommercial circumstances; they do not establish rights for the anticipated commercial Saveium product. This is a material release blocker. The separate `@futo-org/restic-wrapper@1.9.0` declares MIT, which does not resolve the other packages' restrictions. `@immich/ui` declares MIT.

The public upstream repository is AGPL, but its dependency graph is not wholly AGPL. Official FUTO documentation identifies the new cloud backup feature as available starting at Immich v3.4.0: https://docs.futo.cloud/getting-started/immich . See also https://futo.tech/source-first .

The dependency installation completed before the license inspection; the in-progress build was interrupted as soon as the restriction was identified. No binary or bundled FUTO code will be distributed. Keep these libraries out of future commercial-purpose builds unless counsel confirms a suitable separate grant.

The recommended next work is separately reviewed removal of the FUTO cloud orchestrator integration from the AGPL source/build graph, preserving all ordinary local photo backup and database dump/restore paths. Do not copy, modify or bypass the restricted modules themselves. In case separation is not accepted, reevaluate the official v3.3.6 source baseline, commit `587f549f46f1cd1822a06e16dcccecef04ea4565`: its server/web package manifests and pnpm lockfile have no @futo-org dependencies. That alternative needs a review of intervening fixes and a complete dependency/license inventory, not automatic acceptance.

The file `docs/saveium/js-license-metadata.csv` records 1,548 unique resolved package/version/declared-license observations from the local JS dependency install. This is manifest metadata, not an exhaustive SBOM or a legal opinion. Eight packages have no declared license field; their LICENSE/notices and actual distribution graph need verification. Python, native and mobile dependencies/models/fonts remain separate audit gates.

## Approved separation decision — 2026-12-08

Retain the complete Immich v3.4.2 history and AGPL notices. Remove, rather than disable, FUTO Backups from the Saveium build. This covers the three Source First License 1.1 libraries, the MIT restic-wrapper, their now-unreachable transitives, the FUTO restic-proxy and patched restic container layers, API/maintenance hooks, web routes, feature flags, cloud integration and FUTO-specific restore parameters. No restricted package files have been copied to Saveium. Existing references in this historical inventory and the legacy database schema exclusion are documentary/compatibility safeguards, not integrations; no legacy backup data or production schema has been modified.

The pnpm lockfile was regenerated using pinned pnpm 12.15.0. A fresh frozen-lockfile installation of all workspace projects completed; 2,480 distinct package/version/license observations in `docs/saveium/js-license-metadata-after-removal.csv` yielded zero FUTO or manifest-declared Source First/noncommercial matches. Fourteen packages lacked manifest license metadata. This is a dependency graph finding, not final commercial distribution clearance; the original license/notice and full artifact-level review gates above remain.

Native device upload and automatic photo/video backup, database backup/restore routines, local storage folders and their checks remain. Database dumps do not contain the original photo/video files; retain the upstream independent filesystem backup and recovery procedure including the upload/library and other data directories. Historic FUTO data on existing installations is not converted or deleted.
