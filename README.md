# Demo Java Gradle Project

A self-contained Java 17 + Gradle 8.12 demo project with AOSP-style environment setup.

## Quick Start

```bash
source envsetup.sh    # Set up local JDK & Gradle (no system changes)
demo_build            # Build the project
demo_run              # Run the application
demo_run -n Alice     # Greet Alice
demo_clean            # Clean build artifacts
```

## Environment

All tools are local to this project under `env/`:

| Tool | Path | Version |
|------|------|---------|
| JDK | `env/jdk/` | 17.0.12 (aarch64 macOS) |
| Gradle | `env/gradle/` | 8.12 |

`envsetup.sh` only modifies `PATH`, `JAVA_HOME`, and `GRADLE_HOME` for the current shell session.