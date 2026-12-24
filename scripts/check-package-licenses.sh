#!/usr/bin/env bash
# Check the actual crate archives, including any new workspace members.
set -euo pipefail
cd "$(dirname "$0")/.."

for notice in 'Copyright (c) 2025 ryoppippi' 'Copyright (c) 2024 ccstat contributors'; do
    if ! grep -Fxq "$notice" LICENSE; then
        echo "Missing notice in LICENSE: $notice" >&2
        exit 1
    fi
done

target_dir=$(mktemp -d)
trap 'rm -rf "$target_dir"' EXIT
cargo package --workspace --locked --no-verify --target-dir "$target_dir"

for archive in "$target_dir"/package/*.crate; do
    package=$(basename "$archive" .crate)
    if ! tar -xOzf "$archive" "$package/LICENSE" | cmp - LICENSE; then
        echo "$package must include a copy of the workspace LICENSE" >&2
        exit 1
    fi
done
