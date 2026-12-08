# Project status

Checkpoint: 2026-12-08. Development only, not a release.

| Stage | Status |
| --- | --- |
| S1 | Public upstream fork created; official stable tag and SHA verified in local Git; architecture, initial dependency and license inventory prepared. |
| S2 | Pending complete branding, third-party links and release-channel audit. |
| S3 | Pending independent mobile identity and native integration checks. |
| S4 | Pending isolated server image build and Android APK. |
| S5 | Pending iOS source changes and macOS/Xcode/Apple Developer provisioning. |
| S6-S8 | Not started. |

The initial local checkout has 3,586 tracked entries and 11,480 ancestor commits. The working Immich installation and its data were not accessed.

Tooling observed locally: Linux x86_64, Node 24.22.3, pnpm 11.25.0, Java 21.0.13; upstream pins Node 24.22.1, pnpm 12.15.0, Flutter 3.47.2, Java 21.0.2 and Rust 1.98.0. Docker, Flutter and Xcode were not present in the environment. No server, Android or iOS build has been performed.

Initial issues: write access via the GitHub App to the newly created fork must be enabled; baseline branch and PR cannot be claimed until remote references actually exist. Third-party notices and model-level permissions require verification before distribution. Product identity availability has not been verified in app store developer portals. No releases or store publications.
