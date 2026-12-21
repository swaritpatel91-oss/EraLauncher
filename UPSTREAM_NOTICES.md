# Upstream attribution

ERA Launcher Mobile is based on the following open-source projects:

- MojoLauncher — https://github.com/MojoLauncher/MojoLauncher (GNU LGPL-3.0)
- PojavLauncher — https://github.com/PojavLauncherTeam/PojavLauncher (GNU LGPL-3.0)
- MojoExec — https://github.com/MojoLauncher/mojoexec
- GLFW / SDL integrations maintained by MojoLauncher
- Additional libraries and native components listed in the original upstream README and in component-specific license files under `app_mojo/src/main/assets/licenses/`.

The application package namespace in the Android source remains `git.artdeell.mojo` because the imported Java/Kotlin/XML code references it internally. The installable Android application ID is changed to `com.eralauncher.mobile`.

Do not remove upstream copyright notices or third-party license files. When distributing binaries, provide complete corresponding source for the LGPL-covered components and modifications, plus the applicable third-party notices.
