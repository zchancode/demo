#!/usr/bin/env bash
# envsetup.sh — AOSP-style environment setup
# Usage: source envsetup.sh

DEMO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

export JAVA_HOME="${DEMO_ROOT}/env/jdk"
export GRADLE_HOME="${DEMO_ROOT}/env/gradle"

export PATH="${JAVA_HOME}/bin:${GRADLE_HOME}/bin:${PATH}"

alias demo_build='gradle installDist'
alias demo_run='./build/install/demo-app/bin/demo-app'
alias demo_clean='gradle clean'

echo "Demo environment initialized:"
echo "  JAVA_HOME  = ${JAVA_HOME}"
echo "  GRADLE_HOME = ${GRADLE_HOME}"
echo "  java       = $(java -version 2>&1 | head -1)"
echo "  gradle     = $(gradle --version 2>&1 | grep 'Gradle' | head -1)"
echo ""
echo "Available commands:"
echo "  demo_build  — Build the project"
echo "  demo_run    — Run the application"
echo "  demo_clean  — Clean build artifacts"