#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

set_prop() {
	local file="$1" key="$2" value="$3"
	if grep -q "^${key}=" "$file"; then
		sed -i.bak "s|^${key}=.*|${key}=${value}|" "$file"
		rm -f "${file}.bak"
	else
		printf '%s=%s\n' "$key" "$value" >> "$file"
	fi
}

mkdir -p run
if [[ ! -f run/eula.txt ]]; then
	printf 'eula=true\n' > run/eula.txt
else
	set_prop run/eula.txt eula true
fi
if [[ ! -f run/server.properties ]]; then
	: > run/server.properties
fi
set_prop run/server.properties online-mode false
set_prop run/server.properties white-list false

if [[ -n "${GRADLE_FLAGS:-}" ]]; then
	exec ./gradlew runServer $GRADLE_FLAGS
else
	exec ./gradlew runServer
fi
