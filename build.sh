#!/usr/bin/env bash
# Minimal build: Markdown → HTML (+ TXT). No env, no flags, no PDFs.
# Usage:
#   ./build.sh <input.md> [output_basename_or_filename]
#
# Examples:
#   ./build.sh resume-2025.md                # -> resume-2025.html + resume-2025.txt
#   ./build.sh resume-2025.md resume-2025a   # -> resume-2025a.html + resume-2025a.txt
#   ./build.sh resume-2025.md out.html       # -> out.html  (+ out.txt)

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <input.md> [output_basename_or_filename]"
  exit 1
fi

INPUT="$1"
OUTARG="${2:-}"

if [[ ! -f "$INPUT" ]]; then
  echo "Error: input not found: $INPUT"
  exit 1
fi

# Determine output base + extension behavior
basename_noext="$(basename "$INPUT" .md)"
if [[ -z "$OUTARG" ]]; then
  out_base="$basename_noext"
  html_out="${out_base}.html"
  txt_out="${out_base}.txt"
else
  case "$OUTARG" in
    *.html) html_out="$OUTARG"; txt_out="$(basename "${OUTARG}" .html).txt" ;;
    *.txt)  txt_out="$OUTARG";  html_out="$(basename "${OUTARG}" .txt).html" ;;
    *)      html_out="${OUTARG}.html"; txt_out="${OUTARG}.txt" ;;
  esac
fi

# Use resume.css if present in current directory
css_flag=()
if [[ -f "resume.css" ]]; then
  css_flag=( -c "resume.css" )
fi

# Build HTML
pandoc "$INPUT" -s "${css_flag[@]}" -o "$html_out"
# Build TXT
pandoc "$INPUT" -t plain -o "$txt_out"

echo "Built:"
echo "  HTML: $html_out"
echo "  TXT : $txt_out"
