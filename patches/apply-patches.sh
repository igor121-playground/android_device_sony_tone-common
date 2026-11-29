#!/usr/bin/env bash
#
# Apply the device-tree patches to the external repositories after repo sync.
# Already-applied patches are detected and skipped.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
PATCHES="$ROOT/device/sony/tone-common/patches"

apply_patch() {
    local patch="$1"
    local repo="$2"
    local name
    name="$(basename "$patch")"

    if [ ! -d "$ROOT/$repo" ]; then
        echo "skip: $name ($repo not checked out)"
        return 0
    fi

    if git -C "$ROOT/$repo" apply --reverse --check "$patch" 2>/dev/null; then
        echo "already applied: $name"
    elif git -C "$ROOT/$repo" apply --check "$patch" 2>/dev/null; then
        git -C "$ROOT/$repo" apply "$patch"
        echo "applied: $name"
    else
        echo "WARNING: $name does not apply to $repo" >&2
    fi
}

apply_patch "$PATCHES/0001-media-hal-4.9-kernel.patch" "hardware/qcom/media/msm8996"
apply_patch "$PATCHES/0002-nxp-nfc-64bit-fw-path.patch" "."
apply_patch "$PATCHES/0003-camera-provider-ignore-sigpipe.patch" "hardware/interfaces"
