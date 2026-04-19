#!/usr/bin/env sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
ARTIFACTS_DIR="$ROOT_DIR/artifacts"

TARGET_REPO_DIR="$ARTIFACTS_DIR/MagicMount-Metaverse"
META_MM_DIR="$ARTIFACTS_DIR/meta-mm-release"
META_OVERLAY_DIR="$ARTIFACTS_DIR/meta-overlayfs-release"

need_file() {
  if [ ! -e "$1" ]; then
    printf 'Missing required artifact: %s\nRun ./scripts/fetch_artifacts.sh first.\n' "$1" >&2
    exit 1
  fi
}

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    printf 'Missing required command: %s\n' "$1" >&2
    exit 1
  fi
}

need_cmd sha256sum
need_cmd strings
need_cmd objdump
need_cmd rg

need_file "$TARGET_REPO_DIR/bin/mm_amd64"
need_file "$TARGET_REPO_DIR/bin/mm_arm64"
need_file "$TARGET_REPO_DIR/bin/mm_armv7"
need_file "$TARGET_REPO_DIR/bin/mm_overlay_amd64"
need_file "$TARGET_REPO_DIR/bin/mm_overlay_arm64"
need_file "$META_MM_DIR/bin/mm_amd64"
need_file "$META_MM_DIR/bin/mm_arm64"
need_file "$META_MM_DIR/bin/mm_armv7"
need_file "$META_OVERLAY_DIR/meta-overlayfs-x86_64"
need_file "$META_OVERLAY_DIR/meta-overlayfs-aarch64"

printf 'Metaverse mmd hashes\n'
sha256sum \
  "$TARGET_REPO_DIR/bin/mm_amd64" \
  "$TARGET_REPO_DIR/bin/mm_arm64" \
  "$TARGET_REPO_DIR/bin/mm_armv7"

printf '\nmeta-mm release hashes\n'
sha256sum \
  "$META_MM_DIR/bin/mm_amd64" \
  "$META_MM_DIR/bin/mm_arm64" \
  "$META_MM_DIR/bin/mm_armv7"

printf '\nMetaverse overlay hashes\n'
sha256sum \
  "$TARGET_REPO_DIR/bin/mm_overlay_amd64" \
  "$TARGET_REPO_DIR/bin/mm_overlay_arm64"

printf '\nmeta-overlayfs release hashes\n'
sha256sum \
  "$META_OVERLAY_DIR/meta-overlayfs-x86_64" \
  "$META_OVERLAY_DIR/meta-overlayfs-aarch64"

printf '\nmm_amd64 fingerprint\n'
objdump -s -j .comment "$TARGET_REPO_DIR/bin/mm_amd64" | sed -n '1,40p'
strings -n 6 "$TARGET_REPO_DIR/bin/mm_amd64" | rg 'magic_mount\.c|module_tree\.c|build_mount_tree|node_scan_dir|partition_scan_from_modules|clang version' || true

MMRS_CANDIDATE="$ARTIFACTS_DIR/meta-magic_mount-rs-release/bin/magic_mount_rs.aarch64"
if [ -f "$MMRS_CANDIDATE" ]; then
  printf '\nmmrs Rust fingerprint\n'
  strings -n 6 "$MMRS_CANDIDATE" | rg 'rustc version|magic_mount_rs::|__rust_begin_short_backtrace|panicked at' || true
fi
