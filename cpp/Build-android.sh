#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

find_ndk_build() {
    local dir candidate
    for dir in "${ANDROID_NDK_HOME:-}" "${ANDROID_NDK_ROOT:-}"; do
        [[ -n "$dir" ]] || continue
        for candidate in "$dir/ndk-build" "$dir/ndk-build.cmd"; do
            if [[ -f "$candidate" ]]; then
                echo "$candidate"
                return 0
            fi
        done
    done
    if command -v ndk-build >/dev/null 2>&1; then
        command -v ndk-build
        return 0
    fi
    return 1
}

if ! NDK_BUILD="$(find_ndk_build)"; then
    echo "error: ndk-build not found. Set ANDROID_NDK_HOME (or ANDROID_NDK_ROOT) or add the Android NDK to PATH." >&2
    exit 1
fi

cd "$SCRIPT_DIR"

"$NDK_BUILD" clean
"$NDK_BUILD" -j"$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 4)"

echo "Android libraries built in ${SCRIPT_DIR}/libs/<abi>/libefk.so"
