#!/usr/bin/env bash
#
# Host workaround: the prebuilt mke2fs 1.45.4 from the AOSP tree cannot parse
# recent mke2fs.conf files (e.g. Arch's, which contains "orphan_file"), which
# breaks APEX creation and the system/vendor images.
#
# Build-system calls to mke2fs do not reliably inherit MKE2FS_CONFIG, so wrap
# the two host binaries instead and point them at the build's own conf.
#
# Run this once after every `m clean` / `rm -rf out` (the binaries are build
# artifacts).  Safe to run repeatedly.
#
set -euo pipefail

TOP="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)"
CONF="${TOP}/out/host/linux-x86/bin/mke2fs.conf"

if [ ! -f "${CONF}" ]; then
    # Fall back to the in-tree copy if the build host tools have not been
    # generated yet.
    CONF="${TOP}/system/extras/ext4_utils/mke2fs.conf"
fi

[ -f "${CONF}" ] || { echo "mke2fs.conf not found" >&2; exit 1; }

for d in "${TOP}/out/host/linux-x86/bin" "${TOP}/out/soong/host/linux-x86/bin"; do
    [ -f "${d}/mke2fs" ] || continue
    # Already wrapped?
    if grep -q "mke2fs.real" "${d}/mke2fs" 2>/dev/null; then
        echo "already wrapped: ${d}/mke2fs"
        continue
    fi
    mv "${d}/mke2fs" "${d}/mke2fs.real"
    cat > "${d}/mke2fs" <<EOF
#!/bin/sh
MKE2FS_CONFIG=${CONF} exec ${d}/mke2fs.real "\$@"
EOF
    chmod +x "${d}/mke2fs"
    echo "wrapped: ${d}/mke2fs"
done

echo "Using ${CONF}"
