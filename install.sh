#!/usr/bin/env bash
#
# Claude Lecture Script Skills installer
#
# Usage:
#   ./install.sh              # install as symlinks
#   ./install.sh --copy       # install as copied directories
#   ./install.sh --uninstall  # remove installed skills
#   ./install.sh --dir <path> # install into another skills directory

set -euo pipefail

SKILLS=(
  "lecture-script-generator"
  "lecture-script-enhancer"
)

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" >/dev/null 2>&1 && pwd)"
SRC_DIR="$REPO_ROOT/skills"
TARGET_DIR="${HOME}/.claude/skills"
MODE="link"

if [ -t 1 ]; then
  BOLD=$(printf '\033[1m')
  RED=$(printf '\033[31m')
  GREEN=$(printf '\033[32m')
  YELLOW=$(printf '\033[33m')
  RESET=$(printf '\033[0m')
else
  BOLD=""
  RED=""
  GREEN=""
  YELLOW=""
  RESET=""
fi

info() { echo "${BOLD}==>${RESET} $*"; }
ok() { echo "${GREEN}✓${RESET} $*"; }
warn() { echo "${YELLOW}!${RESET} $*"; }
err() { echo "${RED}✗${RESET} $*" >&2; }

while [ $# -gt 0 ]; do
  case "$1" in
    --copy)
      MODE="copy"
      shift
      ;;
    --uninstall)
      MODE="uninstall"
      shift
      ;;
    --dir)
      if [ $# -lt 2 ]; then
        err "--dir requires a path"
        exit 1
      fi
      TARGET_DIR="$2"
      shift 2
      ;;
    -h|--help)
      sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      err "Unknown option: $1"
      err "Usage: $0 [--copy|--uninstall|--dir <path>]"
      exit 1
      ;;
  esac
done

if [ "$MODE" != "uninstall" ] && [ ! -d "$SRC_DIR" ]; then
  err "Missing skills directory: $SRC_DIR"
  err "Run this script from the repository root."
  exit 1
fi

mkdir -p "$TARGET_DIR"

confirm_replace() {
  local name="$1"
  local path="$2"
  local kind="directory"
  if [ -L "$path" ]; then
    kind="symlink"
  fi

  warn "$name already exists as a $kind: $path"
  if [ -n "${ASSUME_YES:-}" ]; then
    return 0
  fi

  read -r -p "    Replace it? [y/N] " reply
  case "$reply" in
    y|Y|yes|YES)
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

case "$MODE" in
  link)
    info "Installing skills as symlinks"
    info "Target: $TARGET_DIR"
    for name in "${SKILLS[@]}"; do
      src="$SRC_DIR/$name"
      dst="$TARGET_DIR/$name"
      if [ ! -d "$src" ]; then
        err "$name source not found: $src"
        continue
      fi
      if [ -e "$dst" ] || [ -L "$dst" ]; then
        if confirm_replace "$name" "$dst"; then
          rm -rf "$dst"
        else
          warn "$name skipped"
          continue
        fi
      fi
      ln -s "$src" "$dst"
      ok "$name -> $(readlink "$dst")"
    done
    ;;

  copy)
    info "Installing skills as copies"
    info "Target: $TARGET_DIR"
    for name in "${SKILLS[@]}"; do
      src="$SRC_DIR/$name"
      dst="$TARGET_DIR/$name"
      if [ ! -d "$src" ]; then
        err "$name source not found: $src"
        continue
      fi
      if [ -e "$dst" ] || [ -L "$dst" ]; then
        if confirm_replace "$name" "$dst"; then
          rm -rf "$dst"
        else
          warn "$name skipped"
          continue
        fi
      fi
      cp -R "$src" "$dst"
      ok "$name copied"
    done
    ;;

  uninstall)
    info "Removing installed skills from $TARGET_DIR"
    for name in "${SKILLS[@]}"; do
      dst="$TARGET_DIR/$name"
      if [ -e "$dst" ] || [ -L "$dst" ]; then
        rm -rf "$dst"
        ok "$name removed"
      else
        warn "$name is not installed"
      fi
    done
    ;;
esac

echo
ok "Done. Restart Claude Code so the skill list refreshes."
