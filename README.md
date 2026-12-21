# ERA Launcher Mobile

**Your world. Your era.** A native Android launcher for Minecraft: Java Edition.

ERA Launcher Mobile is a branded derivative of the MojoLauncher/PojavLauncher Android codebase. It retains the launcher engine and its Android game runtime integration while changing the app identity, application ID, app icon, social links, and visual palette for ERA.

## Current release scope

- Minecraft Java launcher engine inherited from MojoLauncher/PojavLauncher.
- Android profile / instance and version management from the upstream engine.
- Full and no-runtime build flavors.
- Existing support for game versions / mod-loader workflows provided by the imported engine. Compatibility is version-, device-, renderer-, and mod-dependent; do not treat every game version or mod as guaranteed.
- ERA-branded name, icon, purple theme accents, social invite, and application ID (`com.eralauncher.mobile`).
- Migration compatibility with the existing MojoLauncher data-provider namespace, so users can explicitly import eligible local game data from an older MojoLauncher install.
- GitHub Actions workflow for repeatable debug APK builds and optionally signed release APKs.

## Build requirements

- JDK 17
- Android SDK Platform 36 and Build Tools 36.0.0
- Android NDK `29.0.14206865`
- CMake 3.22.1
- Gradle 8.14.5 (the included wrapper downloads it)
- Network access for Android/Gradle dependencies and Java runtime assets

### Native dependencies

The provided source ZIP contains the Android project but, like GitHub-generated source archives, does not preserve Git submodule commit pointers. The folders `glfw`, `mojoexec`, `sdl`, and `NoBlocklist` are fetched by `.github/scripts/bootstrap-native-deps.sh` from their official MojoLauncher repositories for CI. The workflow emits a `native-deps.lock` provenance artifact with the resolved commit IDs. Download that artifact and commit the file to the repository; subsequent builds then use those pinned revisions.

### Build a debug APK

```bash
./gradlew :app_mojo:assembleFullDebug
```

Output:
`app_mojo/build/outputs/apk/full/debug/app_mojo-full-debug.apk`

The `noruntime` flavor omits the bundled Java runtime:

```bash
./gradlew :app_mojo:assembleNoruntimeDebug
```

## Build from a phone

1. Create a GitHub repository for this source and upload the extracted project contents.
2. Open **Actions** and run **ERA Android Build**.
3. Download the `ERA-Launcher-debug-apk` artifact from the completed workflow.
4. Extract the artifact ZIP and install the debug APK on an Android device.

The build runs on GitHub-hosted Linux workers; no PC is needed locally. The first workflow run downloads native dependencies and Android build tools, so it needs a network-enabled runner.

## Signed release APK

Do **not** put a signing key in this repository. Create and protect your own Android signing key. In GitHub repository Settings → Secrets and variables → Actions, configure:

- `ERA_KEYSTORE_BASE64`: Base64-encoded keystore file
- `ERA_KEYSTORE_PASSWORD`: keystore password
- `ERA_KEY_ALIAS`: key alias
- `ERA_KEY_PASSWORD`: key password
- `ERA_VERSION_CODE` (optional repository variable): a positive integer greater than the previously published build when releasing more than once on the same date
- `CURSEFORGE_API_KEY` (optional Actions secret): enables the source's CurseForge modpack search; the value is embedded into the APK resource and is therefore extractable from the app. Only use a key whose terms permit client-side distribution. Without it, the app keeps the source's DUMMY-key behavior and the Modrinth path remains available.

The workflow will build a signed `fullRelease` APK only when these secrets are present. Keep a secure offline backup of the keystore and passwords. Losing the signing key can prevent updates to the same installed app identity.

For local release builds, set `ERA_KEYSTORE_PATH`, `ERA_KEYSTORE_PASSWORD`, `ERA_KEY_ALIAS`, and `ERA_KEY_PASSWORD` in the build environment, then run:

```bash
./gradlew :app_mojo:assembleFullRelease
```

Without a signing key, the release variant is intentionally unsigned and is not install-ready.

## Licensing and attribution

This project is a derivative of **MojoLauncher**, which is based on **PojavLauncher**. The upstream launcher code is licensed under **GNU LGPL-3.0**. The original `LICENSE` file, third-party notices, and source components are retained. Third-party components may have separate licenses; see the original license/credit files and the source directories. When distributing modified builds, comply with LGPL-3.0 and every bundled component's attribution/source obligations. Publish the corresponding modified source alongside the binary release.

ERA Launcher is an independent community project and is not affiliated with, endorsed by, or sponsored by Mojang Studios, Microsoft, MojoLauncher, or PojavLauncher. Minecraft is a trademark of Mojang Studios.

## Before calling a build production-ready

A successful CI build only proves that the code compiles. The uploaded archive identifies upstream base commit `39baabb80d1c57ef0a45caec62a09c1292e0da16`, which was used for a MojoLauncher nightly build dated 7 May 2026; upstream published a newer `Justicia` Hotfix 2 release on 8 December 2026. Sync and review the newer upstream fixes before public distribution. Then test sign-in, account removal, installs, downloads, storage permissions, controller/touch input, audio, graphics drivers, renderer switching, game start/exit, crash recovery, updates, and data migration on multiple real Android devices. Complete a privacy/data-handling review and publish a privacy policy matching the exact build and enabled features. No APK from this workspace has been built or device-tested in this environment.
