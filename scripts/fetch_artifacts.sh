#!/usr/bin/env sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
ARTIFACTS_DIR="$ROOT_DIR/artifacts"

TARGET_REPO_URL="${TARGET_REPO_URL:-https://github.com/FHYUYO/MagicMount-Metaverse.git}"
TARGET_REPO_DIR="$ARTIFACTS_DIR/MagicMount-Metaverse"
TARGET_REPO_REF="${TARGET_REPO_REF:-main}"

META_MM_URL="${META_MM_URL:-https://github.com/KernelSU-Modules-Repo/meta-mm/releases/download/v1.0.1-sprout/meta-magic_mount-v1.0.1-sprout-release.zip}"
META_MM_ZIP="$ARTIFACTS_DIR/meta-mm-release.zip"
META_MM_DIR="$ARTIFACTS_DIR/meta-mm-release"

META_OVERLAY_URL="${META_OVERLAY_URL:-https://github.com/KernelSU-Modules-Repo/meta-overlayfs/releases/download/v1.3.1/meta-overlayfs-13100-1.3.1.zip}"
META_OVERLAY_ZIP="$ARTIFACTS_DIR/meta-overlayfs-release.zip"
META_OVERLAY_DIR="$ARTIFACTS_DIR/meta-overlayfs-release"

MMRS_URL="${MMRS_URL:-https://github.com/Tools-cx-app/meta-magic_mount-rs/releases/download/v3.1.3/magic_mount_rs-3.1.3-678.zip}"
MMRS_ZIP="$ARTIFACTS_DIR/meta-magic_mount-rs-release.zip"
MMRS_DIR="$ARTIFACTS_DIR/meta-magic_mount-rs-release"

mkdir -p "$ARTIFACTS_DIR"

if [ ! -d "$TARGET_REPO_DIR/.git" ]; then
  git clone --depth=1 "$TARGET_REPO_URL" "$TARGET_REPO_DIR"
else
  git -C "$TARGET_REPO_DIR" fetch --depth=1 origin "$TARGET_REPO_REF"
  git -C "$TARGET_REPO_DIR" reset --hard "origin/$TARGET_REPO_REF"
fi

if [ "$TARGET_REPO_REF" != "main" ]; then
  git -C "$TARGET_REPO_DIR" fetch --depth=1 origin "$TARGET_REPO_REF"
  git -C "$TARGET_REPO_DIR" checkout -f FETCH_HEAD
fi

curl -L "$META_MM_URL" -o "$META_MM_ZIP"
rm -rf "$META_MM_DIR"
unzip -o -d "$META_MM_DIR" "$META_MM_ZIP" >/dev/null

curl -L "$META_OVERLAY_URL" -o "$META_OVERLAY_ZIP"
rm -rf "$META_OVERLAY_DIR"
unzip -o -d "$META_OVERLAY_DIR" "$META_OVERLAY_ZIP" >/dev/null

curl -L "$MMRS_URL" -o "$MMRS_ZIP"
rm -rf "$MMRS_DIR"
unzip -o -d "$MMRS_DIR" "$MMRS_ZIP" >/dev/null

printf 'Artifacts ready in %s\n' "$ARTIFACTS_DIR"
printf 'Target ref: %s\n' "$TARGET_REPO_REF"
