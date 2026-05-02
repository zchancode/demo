#!/usr/bin/env bash
# setup-env.sh — Download JDK 17 and Gradle 8.12 to env/
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ENV_DIR="${SCRIPT_DIR}/env"

ARCH="$(uname -m)"
OS="$(uname -s | tr '[:upper:]' '[:lower:]')"

if [ "$OS" != "darwin" ]; then
    echo "This script currently only supports macOS. PRs welcome!"
    exit 1
fi

case "$ARCH" in
    arm64) JDK_ARCH="aarch64" ;;
    x86_64) JDK_ARCH="x64" ;;
    *) echo "Unsupported architecture: $ARCH"; exit 1 ;;
esac

JDK_URL="https://download.oracle.com/java/17/archive/jdk-17.0.12_macos-${JDK_ARCH}_bin.tar.gz"
GRADLE_URL="https://services.gradle.org/distributions/gradle-8.12-bin.zip"

mkdir -p "${ENV_DIR}"

if [ -d "${ENV_DIR}/jdk/bin" ]; then
    echo "JDK already exists at ${ENV_DIR}/jdk, skipping."
else
    echo "Downloading JDK 17..."
    TMPFILE=$(mktemp /tmp/jdk-XXXXXX.tar.gz)
    curl -fSL -o "$TMPFILE" "$JDK_URL"
    echo "Extracting JDK..."
    tar xzf "$TMPFILE" -C "${ENV_DIR}"
    mv "${ENV_DIR}"/jdk-17*.jdk "${ENV_DIR}"/jdk-tmp 2>/dev/null || true
    mkdir -p "${ENV_DIR}/jdk"
    if [ -d "${ENV_DIR}/jdk-tmp/Contents/Home" ]; then
        mv "${ENV_DIR}/jdk-tmp/Contents/Home/"* "${ENV_DIR}/jdk/"
        rm -rf "${ENV_DIR}/jdk-tmp"
    else
        mv "${ENV_DIR}/jdk-tmp/"* "${ENV_DIR}/jdk/" 2>/dev/null || true
        rm -rf "${ENV_DIR}/jdk-tmp"
    fi
    rm -f "$TMPFILE"
    echo "JDK 17 installed at ${ENV_DIR}/jdk"
fi

if [ -d "${ENV_DIR}/gradle/bin" ]; then
    echo "Gradle already exists at ${ENV_DIR}/gradle, skipping."
else
    echo "Downloading Gradle 8.12..."
    TMPFILE=$(mktemp /tmp/gradle-XXXXXX.zip)
    curl -fSL -o "$TMPFILE" "$GRADLE_URL"
    echo "Extracting Gradle..."
    unzip -q "$TMPFILE" -d "${ENV_DIR}"
    mv "${ENV_DIR}/gradle-8.12" "${ENV_DIR}/gradle"
    rm -f "$TMPFILE"
    echo "Gradle 8.12 installed at ${ENV_DIR}/gradle"
fi

echo ""
echo "Run 'source envsetup.sh' to set up the environment."