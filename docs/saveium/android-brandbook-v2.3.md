# Android brand integration — working draft

Based on brandbook v2.3, DS04, Graphics 02 and Motion 03. Base: 606fdf0a2c396ade96e71169bb7a4db24b078087 (successful initial Android smoke test).

- Default palette: Foundation 01 (light) and QA adaptation of Night/Ice (dark); existing optional user color presets preserved.
- All 120 supplied icons are included with exact contours and the original SVG sprite. Ten mapped to navigation and primary controls in this pass.
- Removed decorative logo rotation, gradient loader and backup gradient panel; retained functional progress indicators.
- Four-unit control radii, visible focus, 200 ms tab transition and reduced-motion support.
- Dark surface steps are implementation proposals, not new brand standards.
- Original SAVEIUM wordmarks, compact E, Android launcher/adaptive/monochrome icons and static native splash resources are integrated. User authorized publication of application artwork in the public fork on 2026-12-09.
- The full internal brandbook, corporate materials and signing keys remain outside the repository. No store publication, commercial release or trademark clearance is implied. Preserve all upstream AGPL and original notices.
- Additional icon mapping, typography and visual/legal review remain pending.
- No changes to server behavior, data model, app ID, production infrastructure or iOS build.

CI runs the brand tests, builds the Android debug APK, checks signatures and dependencies and retains the verified APK with SHA-256 for one day. Device review pending.

## Device acceptance correction — 2026-12-09

Tester reports that launcher, splash, logo, navigation and rotation still appear as in the original build. Visual acceptance failed. The previous QA artifacts were distinct by SHA-256 but shared the same package version and filename; the installed APK has not been independently identified. Android default debug signing can also prevent upgrades between ephemeral runners. Do not uninstall or erase existing app data without explicit tester approval.

This revision renders original SVG wordmarks directly in the login/splash and gallery header, requires all branded assets in the APK, prints certificate fingerprints, and distinguishes each brand QA build by version name, increasing CI build number, APK filename, artifact name and build-info.txt. The production identifier and compatibility version 3.4.2 are unchanged. Stable protected QA signing remains a separate requirement. Physical-device validation is still required.
