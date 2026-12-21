# ERA Launcher Mobile — Release Status

**Status: Pre-release build candidate. Not yet certified for public production distribution.**

## Project identity

- App name: ERA Launcher
- Android application ID: `com.eralauncher.mobile`
- Debug application ID: `com.eralauncher.mobile.debug`
- Android source namespace retained for upstream compatibility: `git.artdeell.mojo`
- Launcher engine: MojoLauncher/PojavLauncher-derived source

## Included in this source package

- Existing Java Edition launcher engine and Android UI from the supplied source.
- Microsoft/Xbox/Minecraft sign-in implementation inherited from the engine.
- Instance/profile and game-version management.
- Mod-loader and installer workflows present in the supplied engine.
- Modrinth/CurseForge modpack discovery and local modpack import flows present in the source.
- Custom touch-control editor and renderer configuration from the source.
- ERA app label, app icon, dark-purple color palette, social/community link, and application ID.
- GitHub Actions build workflow, native dependency bootstrap, dependency-revision provenance, and owner-controlled signing configuration.
- Removal of upstream publisher keystores from the deliverable.

## Remaining release gates

1. **Refresh the upstream engine source.** The supplied ZIP is commit `39baabb80d1c57ef0a45caec62a09c1292e0da16` (the May 7, 2026 nightly source). The upstream project published a newer release in December 2026. Update and re-apply the ERA branding patch before publishing.
2. **Pin native dependencies.** Run CI once, download `ERA-native-deps-lock`, and commit the resulting `native-deps.lock` so builds use fixed GLFW, MojoExec, SDL, and NoBlocklist commits.
3. **Compile and inspect the release.** Verify the CI build, APK signature, package ID, permissions, and bundled native libraries.
4. **Test on physical devices.** Test Microsoft sign-in, game ownership checks, game installation, supported versions/loaders, downloads, storage migration, touch controls, external keyboard/mouse/gamepad, audio, renderer changes, crashes, and update/upgrade behavior across several Android GPU/device families.
5. **Finish legal and privacy review.** Review LGPL-3.0 and all bundled component licenses, publish the matching source, complete the privacy notice, and verify all third-party service disclosures.
6. **Sign with the ERA owner's key.** The source intentionally contains no signing key. Configure the ERA signing secrets in GitHub Actions and retain an offline backup of the key.

## Build status in this workspace

The Android build could not be executed here: the Gradle wrapper could not download Gradle because outbound network access to `services.gradle.org` is unavailable, and no Android SDK/NDK is installed in the workspace. XML resources were parsed successfully, but that is not a substitute for an Android compile or device test.

Do not label or distribute this source as a verified production release until all release gates above are complete.
