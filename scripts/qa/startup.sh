#!/bin/bash
# Only run on a disposable GitHub-hosted machine, without input permissions.
set -euo pipefail
[[ "$GITHUB_ACTIONS" = true ]]
app="$1/Build/Products/Release/LumaMos.app/Contents/MacOS/LumaMos"
probe() {
    local mode="$1"
    shift
    "$@" "$app" > "$RUNNER_TEMP/start-$mode.log" 2>&1 &
    local pid=$!
    for i in {1..12}; do
        sleep 1
        if ! kill -0 "$pid" 2>/dev/null; then cat "$RUNNER_TEMP/start-$mode.log"; return 1; fi
        if /usr/sbin/lsof -nP -a -p "$pid" -i; then
            kill "$pid" || true
            echo "Unexpected Internet socket ($mode)"
            return 1
        fi
    done
    kill "$pid"
    wait "$pid" || true
    echo "PASS: $mode startup stayed alive, no IP sockets in 12 samples"
}
probe normal
probe blocked /usr/bin/sandbox-exec -p '(version 1)(allow default)(deny network-outbound (remote ip "*:*"))'
