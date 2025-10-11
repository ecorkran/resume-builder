
# Markdown → HTML + Text Converter

Converts markdown documents to HTML and plain text. Designed for resumes, cover letters, proposals, and other professional documents.

## Install
```bash
brew install pandoc
```

## Usage
```bash
./build.sh <input.md>                           # → input.html + input.txt
./build.sh <input.md> output-name               # → output-name.html + output-name.txt
./build.sh -c custom.css <input.md>             # Use custom CSS
./build.sh -c screen.css <input.md>             # Use screen-optimized CSS
```

### Options
- `-c, --css` - Specify a CSS file or URL (default: `resume.css` if present)

### Examples
```bash
./build.sh resume-2025.md                       # Basic conversion
./build.sh resume-2025.md resume-final          # Custom output name
./build.sh -c cover-letter.css letter.md        # Custom CSS
./build.sh -c screen.css proposal.md            # Screen-optimized CSS
```

## Creating PDFs
1. Open the generated HTML file in your browser
2. Print (Cmd+P on macOS)
3. Save as PDF
4. Enable "Print backgrounds" for full styling

This gives you text-selectable, ATS-friendly PDFs without additional tools.

## CSS Files
- `resume.css` - PDF/print-optimized with tight margins (default)
- `cover-letter.css` - Cover letter formatting
- `screen.css` - Comfortable margins for screen reading
- Or provide your own with `-c your-style.css`

## Tips
- Keep documents as `.md` - version control friendly
- Build HTML/TXT when needed
- Test PDFs by selecting text in Preview - if you can copy it, ATS can read it

