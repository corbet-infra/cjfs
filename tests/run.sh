#!/usr/bin/env bash
# SPDX-License-Identifier: LGPL-3.0-or-later
set -eu
d=$(cd "$(dirname "$0")" && pwd); t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
CJFS_CACHE_DIR_FMT=/cache/%s "$d/../bin/cjfs-check-options" "$d/fixtures/gateway.yaml" "$d/fixtures/csi.yaml"
sed 's/jfs-b}/jfs-b}\n        x: 1/;s/\[writeback, no-usage-report, backup-meta=0, "cache-dir=\/cache\/jfs-b"\]/[writeback, no-usage-report, "cache-dir=\/cache\/jfs-b"]/' "$d/fixtures/csi.yaml" > "$t/bad.yaml"
if "$d/../bin/cjfs-check-options" "$d/fixtures/gateway.yaml" "$t/bad.yaml" 2>/dev/null; then echo "bad fixture passed"; exit 1; fi
echo "cjfs tests: ok"
