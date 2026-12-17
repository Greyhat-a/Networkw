# NETGUARD

Android network monitoring, diagnostics and optimisation app. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the architecture, directory
structure, permissions model, design system, and the limits/risks of Android
network optimisation.

**Status:** Phase 1 (scaffold, theme, navigation) and Phase 2 (connectivity
monitoring) are implemented. Phases 3–6 (speed/latency/DNS testing,
optimisation, analytics/history, background monitoring, polish) are not yet
built.

## Building in a GitHub Codespace

This repo includes a `.devcontainer` that installs JDK 17 and the Android SDK
automatically.

1. On the repo's GitHub page: **Code → Codespaces → Create codespace on
   main**. First boot runs `.devcontainer/setup-android-sdk.sh`, which
   downloads the Android SDK cmdline-tools, accepts the SDK licenses, and
   installs `platforms;android-35` and `build-tools;35.0.0`. This needs the
   outbound internet a Codespace has and this project's own sandboxed build
   environment did not — that script has not been run end-to-end yet, so
   watch its output on first create and report anything it gets wrong about
   package names or the cmdline-tools download URL.
2. Once it finishes:
   ```bash
   ./gradlew tasks          # sanity check: confirms AGP/Kotlin/Hilt resolve
   ./gradlew testDebugUnitTest
   ./gradlew assembleDebug
   ```
3. To install on a device or emulator attached to the Codespace:
   ```bash
   ./gradlew installDebug
   ```

## Versions pinned from memory — verify these

`gradle/libs.versions.toml` pins AGP 8.7.3, Kotlin 2.0.21, Compose BOM
2024.10.01, Hilt 2.52, and related library versions. These were set without
being able to resolve them against Google's/Maven Central's actual index from
this sandbox (outbound package-registry access here is allow-listed and
Google's Maven repo isn't on it). If `./gradlew tasks` fails to resolve a
plugin or dependency, that version is the first thing to check — bump it in
`gradle/libs.versions.toml` and retry.

## What has and hasn't been verified

- ✅ Every Gradle Kotlin file was written and reviewed by hand for syntax and
  cross-file API consistency (matching constructor/function signatures,
  correct imports, correct `Measurement` sealed-class usage).
- ✅ Unit tests exist for the pure-Kotlin logic (`MeasurementTest`,
  `InMemoryNetworkEventLogTest`) and can run on the JVM without the Android
  SDK — not yet executed in this environment though, since `gradle` here
  cannot resolve the Android Gradle Plugin at all (network-restricted
  sandbox), which blocks even JVM-only tasks in an Android project.
- ❌ Nothing in this repository has been compiled. The first real compile
  needs to happen in the Codespace (or any machine with the Android SDK).
  Expect to fix at least minor issues on that first build — treat this as a
  careful draft, not as verified-working code.
