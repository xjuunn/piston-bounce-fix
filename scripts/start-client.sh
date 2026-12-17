#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ -n "${GRADLE_FLAGS:-}" ]]; then
	exec ./gradlew runClient $GRADLE_FLAGS
else
	exec ./gradlew runClient
fi
