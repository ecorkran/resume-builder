
# Markdown → ATS‑Friendly PDF (macOS)

Converts your markdown (.md) resume to HTML and text.  Defaults to current directory for input,
output.  
This kit gives you reliable, selectable‑text PDFs from Markdown without fighting Pages or LaTeX.

## Install
```bash
brew install pandoc wkhtmltopdf
```

## Build
```bash
./build.sh erik_corkran_resume_healthcare.md resume.pdf
./build-cover-letter.sh cover-letter.md cover-letter.pdf
```

- PDFs are text‑selectable (ATS‑friendly).
- Styling lives in `resume.css` / `cover-letter.css` – tweak once, reuse forever.
- Uses Pandoc → HTML → wkhtmltopdf (no 3GB LaTeX install).

## Tips
- Keep your resume as `.md`. Export only when needed.
- Test PDFs by opening in Preview and selecting text. If you can copy text, ATS can read it.
- To print from a browser instead: `pandoc ... -o out.html` then Cmd+P → Save as PDF (enable “Print backgrounds”).

