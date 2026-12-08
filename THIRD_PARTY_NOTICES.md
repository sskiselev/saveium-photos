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
