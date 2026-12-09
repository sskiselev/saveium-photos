# Android brand integration — working draft

Based on brandbook v2.3, DS04, Graphics 02 and Motion 03. Base: 606fdf0a2c396ade96e71169bb7a4db24b078087 (successful initial Android smoke test).

- Default palette: Foundation 01 (light) and QA adaptation of Night/Ice (dark); existing optional user color presets preserved.
- Four original supplied navigation icons and six original control icons, no new dependency.
- Removed decorative logo rotation, gradient loader and backup gradient panel; retained functional progress indicators.
- Four-unit control radii, visible focus, 200 ms tab transition and reduced-motion support.
- Dark surface steps are implementation proposals, not new brand standards.
- Login and Flutter splash now have a single wordmark slot; header uses a fixed full-width image. New artwork is not published in the public fork. Private asset overlay and visual/legal review are required. Additional icons and Noto typography are still pending. Do not treat this partial draft as a finished branded APK.
- Brandbook and unpublished logo masters are not committed to this public fork. No public release authorized.
- No changes to server behavior, data model, app ID, production infrastructure or iOS build.

CI now builds this draft branch without uploading an APK and runs brand contrast tests. CI/device review pending. Preserve AGPL and original notices.
