#!/usr/bin/env bash
set -euo pipefail

BUILD="6fes-75fadf"
TOPICS=("waveplate-planner" "convene-tracker" "daily-checklist")

case "${1:-}" in
  --list|-l) printf '%s\n' "${TOPICS[@]}" ;;
  --build|-b) printf '%s\n' "$BUILD" ;;
  *) printf 'usage: %s {--list|--build}\n' "$(basename "$0")" >&2; exit 64 ;;
esac
