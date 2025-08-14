#!/usr/bin/env bash
# Minimal build: Markdown → HTML (+ TXT). No env, no PDFs.
# Usage:
#   ./build.sh [-c css_file] <input.md> [output_basename_or_filename]
#
# Options:
#   -c, --css  CSS file or URL for HTML output (default: use ./resume.css if present)
#
# Examples:
#   ./build.sh resume-2025.md                # -> resume-2025.html + resume-2025.txt
#   ./build.sh resume-2025.md resume-2025a   # -> resume-2025a.html + resume-2025a.txt
#   ./build.sh resume-2025.md out.html       # -> out.html  (+ out.txt)

set -euo pipefail

CSS_FILE=""
positional=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    -c|--css)
      if [[ $# -lt 2 ]]; then
        echo "Error: -c|--css requires a file path"
        echo "Usage: $0 [-c css_file] <input.md> [output_basename_or_filename]"
        exit 1
      fi
      CSS_FILE="$2"
      shift 2
      ;;
    -h|--help)
      echo "Usage: $0 [-c css_file] <input.md> [output_basename_or_filename]"
      exit 0
      ;;
    --)
      shift
      break
      ;;
    -*)
      echo "Error: unknown option: $1"
      echo "Usage: $0 [-c css_file] <input.md> [output_basename_or_filename]"
      exit 1
      ;;
    *)
      positional+=("$1")
      shift
      ;;
  esac
done

# Collect any remaining args after --
if [[ $# -gt 0 ]]; then
  positional+=("$@")
fi

if [[ ${#positional[@]} -lt 1 ]]; then
  echo "Usage: $0 [-c css_file] <input.md> [output_basename_or_filename]"
  exit 1
fi

INPUT="${positional[0]}"
OUTARG="${positional[1]:-}"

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

# CSS handling: use provided CSS (file or URL), else fallback to ./resume.css if present
css_flag=()
if [[ -n "$CSS_FILE" ]]; then
  css_flag=( -c "$CSS_FILE" )
elif [[ -f "resume.css" ]]; then
  css_flag=( -c "resume.css" )
fi

# Build HTML
pandoc "$INPUT" -s "${css_flag[@]}" -o "$html_out"
# Build TXT
pandoc "$INPUT" -t plain -o "$txt_out"

echo "Built:"
echo "  HTML: $html_out"
echo "  TXT : $txt_out"
