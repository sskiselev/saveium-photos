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
