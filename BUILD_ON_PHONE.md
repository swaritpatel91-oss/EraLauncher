# Build the playable ERA APK using only an Android phone

This source package contains the MojoLauncher-derived Android game-launcher engine, not a prebuilt APK. The `full` flavor is the one that includes the Java runtime assets. Do not choose the `noruntime` flavor if you want the full launcher package.

## Build steps

1. Download and extract `ERA_Launcher_Mobile_Playable_Build_Source.zip` on your phone.
2. Create a new GitHub repository and upload **all extracted files and folders**, including the hidden `.github` folder. Keep the folder structure unchanged.
3. In the repository, open **Actions**. If GitHub asks, enable Actions for the repository.
4. Select **ERA Android Build** and tap **Run workflow**.
5. Wait for the workflow to finish. A successful run will show a green check mark.
6. Open that run, scroll to **Artifacts**, and download `ERA-Launcher-debug-apk`.
7. Extract the artifact ZIP. Install `app_mojo-full-debug.apk` on your Android phone. Android may ask you to allow installs from the browser or file manager you used.

The first cloud build can take a while because it downloads Android SDK/NDK packages, native engine sources and build dependencies.

## What the workflow verifies

- APK exists and is non-empty.
- Package ID is `com.eralauncher.mobile.debug`.
- APK alignment check passes.
- Android APK signature verification passes.
- SHA-256 checksum is included beside the APK.

## Debug vs public release

The debug APK is installable for testing but is not the final public release. For a signed release APK, create your own Android signing key and configure the four GitHub Actions secrets described in `README.md`: `ERA_KEYSTORE_BASE64`, `ERA_KEYSTORE_PASSWORD`, `ERA_KEY_ALIAS`, and `ERA_KEY_PASSWORD`. Never upload the keystore or passwords into the repository or this chat. Back up the keystore securely; the same key is required for future updates to the same application ID.

## First-run gameplay

After installation, open ERA Launcher, complete the sign-in flow using your own Microsoft/Minecraft account, choose a Minecraft version compatible with your device, download the game files, and launch. You need a legitimate Minecraft: Java Edition entitlement. Performance and compatibility vary by phone, GPU, renderer, game version and mods. Test with a lightweight vanilla profile first.

## Honest status

This environment cannot compile the APK because it has no Android SDK/NDK and cannot reach `services.gradle.org` to download Gradle. The GitHub Actions workflow is prepared to perform the build on a network-enabled runner. A green workflow run verifies compilation and APK packaging; actual playability still needs on-device testing of sign-in, download, world launch, controls, graphics and audio.
