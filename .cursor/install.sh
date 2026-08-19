#!/usr/bin/env bash
# Idempotent repository bootstrap for the SonarQube Java custom-rules plugin.
# Compiles the plugin, runs the rule unit tests and produces the plugin jar,
# warming the local Maven repository so later builds are offline-friendly.
set -euo pipefail

export JAVA_HOME="${JAVA_HOME:-/opt/java/current}"
export M2_HOME="${M2_HOME:-/opt/maven/current}"
export PATH="${JAVA_HOME}/bin:${M2_HOME}/bin:${PATH}"

echo "Using Java: $(java -version 2>&1 | head -n1)"
echo "Using Maven: $(mvn -version 2>&1 | head -n1)"

cd "$(dirname "$0")/.."

mvn -B -ntp clean package
