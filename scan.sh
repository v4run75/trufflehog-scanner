#!/usr/bin/env bash
# scan.sh — run trufflehog against the entire filesystem and save results
#
# Usage:
#   ./scan.sh [output_file]
#
# Output defaults to: results/scan-<timestamp>.json
# Each run appends a new timestamped file so history is preserved.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BINARY="$SCRIPT_DIR/bin/trufflehog"
RESULTS_DIR="$SCRIPT_DIR/results"
TIMESTAMP=$(date -u +"%Y-%m-%dT%H-%M-%SZ")
OUTPUT="${1:-$RESULTS_DIR/scan-${TIMESTAMP}.json}"

mkdir -p "$RESULTS_DIR"

echo "[trufflehog-scanner] Starting filesystem scan at $(date -u)"
echo "[trufflehog-scanner] Output: $OUTPUT"

# Scan the entire filesystem.
# --json           structured output, one finding per line
# --no-update      don't auto-update the binary mid-scan
# --concurrency    parallel workers (tune to CPU count)
# Skip /proc /sys /dev as they are virtual and will produce noise/hangs.
"$BINARY" filesystem / \
    --json \
    --no-update \
    --concurrency=4 \
    --exclude-paths="$SCRIPT_DIR/exclude.txt" \
    2>"$RESULTS_DIR/scan-${TIMESTAMP}.stderr.log" \
    | tee "$OUTPUT"

FINDINGS=$(wc -l < "$OUTPUT" || echo 0)
echo ""
echo "[trufflehog-scanner] Done. Findings: $FINDINGS"
echo "[trufflehog-scanner] Results written to: $OUTPUT"
