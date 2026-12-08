# Upstream baseline and maintenance

- Canonical upstream: https://github.com/immich-app/immich
- Selected stable release as checked on 2026-12-08: [v3.4.2](https://github.com/immich-app/immich/releases/tag/v3.4.2)
- Exact commit: `b6b4b80df113656bfa4872cab31c7319e89438a9`
- Intended immutable baseline branch: `saveium/base-v3.4.2`
- Product source: https://github.com/sskiselev/saveium-photos (public GitHub fork).
- Upstream compatibility version is 3.4.2. Do not increment it solely to change Saveium branding. Assign a distinct artifact revision at the first built release.
- The upstream branch `main` is not a tested product branch. No merge or deployment without approval.

## Update procedure

1. Fetch official upstream tags and verify the tag resolves to the recorded full commit (not a moving branch).
2. Review upstream release notes, security fixes, schema changes, dependencies, licenses, and client/server compatibility.
3. Create a new stable baseline branch from the verified tag; port the accepted product commits on a separate integration branch.
4. Check the branding boundary, re-run builds and functional tests using synthetic accounts/assets, and verify migration/restore/rollback.
5. Link corresponding source, lockfiles, scripts and license notices to the exact candidate artifact. Keep signing keys outside the repository.
6. Only after acceptance identify an installable Saveium release. Never direct clients to upstream APKs as if they were Saveium updates.

Local setup:
```sh
git clone https://github.com/sskiselev/saveium-photos.git
cd saveium-photos
git remote add upstream https://github.com/immich-app/immich.git
git fetch upstream --tags
git rev-parse 'v3.4.2^{commit}'
```
