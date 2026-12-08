# Saveium Photos roadmap

The first candidate is a minimal, independent self-hosted build on a pinned Immich baseline. Preserve validated functionality and technical compatibility.

- S1 — verify official stable tag, public fork, architecture, toolchains and initial licensing; reviewable PR.
- S2 — web/server: independent visual identity, user-facing copy, metadata, emails, links, source attribution and update-channel behavior; no database or API reshaping.
- S3 — mobile: independent Android/iOS IDs, launcher assets, native URL/OAuth callbacks, app groups, extensions, background tasks and local configuration.
- S4 — reproducible server containers and independently installable Android test APK/AAB; isolated volumes and versioned deployment bundle; no public publishing.
- S5 — build and test iOS when macOS/Xcode and provisioning are available, record blockers otherwise.
- S6 — verify synthetic upload/backup, albums, search, face recognition, ML, maps, sharing, video, user administration, export, backup/restore and upgrades.
- S7 — publish candidate *source* with exact build/revision metadata; provide installation and recovery instructions; no production deployment.
- S8 — legal and operational acceptance, distribution decisions and pilot deployment only with explicit authorization.

Release blocker: verify licenses, corresponding source availability, third-party services/trademarks, all relevant tests, and distinct update artifact provenance. No additional product features or centralized photo service in this release scope.
