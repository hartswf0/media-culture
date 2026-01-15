#!/bin/bash
# Generate PDF-ready HTML with clickable links from pdf.md
# Usage: ./generate_pdf.sh [input.md] [output_name]

INPUT_FILE="${1:-pdf.md}"
OUTPUT_BASE="${2:-LMC 2400 _ Spring 2026}"

echo "📄 Converting $INPUT_FILE..."

# Check if pandoc is installed
if ! command -v pandoc &> /dev/null; then
    echo "❌ Error: pandoc is not installed."
    echo "Install with: brew install pandoc"
    exit 1
fi

# Check if input file exists
if [ ! -f "$INPUT_FILE" ]; then
    echo "❌ Error: Input file '$INPUT_FILE' not found."
    exit 1
fi

# Generate a beautiful, print-ready HTML file
HTML_OUTPUT="${OUTPUT_BASE}.html"

pandoc "$INPUT_FILE" \
    -o "$HTML_OUTPUT" \
    --standalone \
    --metadata title="LMC 2400 | Spring 2026" \
    --metadata author="Watson Hartsoe" \
    -H /dev/stdin << 'STYLE'
<style>
  @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=IBM+Plex+Mono:wght@400;600&display=swap');
  
  :root {
    --primary: #0066cc;
    --primary-dark: #004499;
    --accent: #e63946;
    --text: #222;
    --text-light: #555;
    --bg-light: #f8f9fa;
    --border: #ddd;
  }
  
  body {
    font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
    max-width: 8.5in;
    margin: 0 auto;
    padding: 0.75in;
    line-height: 1.7;
    color: var(--text);
    font-size: 11pt;
    background: #fff;
  }
  
  /* ACT HEADERS - Big, bold, distinctive */
  h1 {
    font-size: 28pt;
    font-weight: 700;
    color: #1a1a2e;
    margin-top: 0.6in;
    margin-bottom: 0.3in;
    padding: 16px 20px;
    background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
    color: white;
    border-radius: 8px;
    text-transform: uppercase;
    letter-spacing: 1px;
  }
  
  /* First h1 - no page break */
  h1:first-of-type {
    margin-top: 0;
  }
  
  /* WEEK HEADERS */
  h2 {
    font-size: 18pt;
    font-weight: 600;
    color: var(--primary);
    margin-top: 0.5in;
    margin-bottom: 12px;
    padding-bottom: 8px;
    border-bottom: 3px solid var(--primary);
  }
  
  /* SESSION HEADERS */
  h3 {
    font-size: 14pt;
    font-weight: 600;
    color: #333;
    margin-top: 0.35in;
    margin-bottom: 8px;
    padding: 8px 12px;
    background: var(--bg-light);
    border-left: 4px solid var(--primary);
    border-radius: 0 4px 4px 0;
  }
  
  h4 {
    font-size: 12pt;
    font-weight: 600;
    color: var(--text);
    margin-top: 0.25in;
  }
  
  /* HYPERLINKS - Blue and obvious! */
  a {
    color: var(--primary) !important;
    text-decoration: underline !important;
    font-weight: 500;
  }
  a:hover {
    color: var(--primary-dark) !important;
  }
  
  /* Code blocks - for <text>, <code>, etc. */
  code {
    font-family: 'IBM Plex Mono', 'Consolas', monospace;
    background: #fff3cd;
    padding: 2px 6px;
    border-radius: 4px;
    font-size: 10pt;
    color: #856404;
    border: 1px solid #ffc107;
  }
  
  pre {
    padding: 12px;
    overflow-x: auto;
    border: 1px solid var(--border);
    background: var(--bg-light);
    border-radius: 4px;
    font-size: 10pt;
  }
  
  pre code {
    background: transparent;
    border: none;
    padding: 0;
    color: #333;
  }
  
  /* Lists */
  ul, ol {
    margin-left: 0.25in;
    margin-bottom: 12px;
  }
  li {
    margin-bottom: 8px;
    line-height: 1.6;
  }
  
  /* Nested lists (sub-bullets) */
  li ul, li ol {
    margin-top: 6px;
    margin-bottom: 6px;
  }
  
  /* Bold text */
  strong {
    font-weight: 600;
    color: #111;
  }
  
  /* Italic */
  em {
    font-style: italic;
    color: var(--text-light);
  }
  
  /* Horizontal rules - Act separators */
  hr {
    border: none;
    height: 4px;
    background: linear-gradient(90deg, var(--primary) 0%, var(--accent) 100%);
    margin: 0.5in 0;
    border-radius: 2px;
  }
  
  /* Tables */
  table {
    border-collapse: collapse;
    width: 100%;
    margin: 12px 0;
  }
  th, td {
    border: 1px solid var(--border);
    padding: 10px;
    text-align: left;
  }
  th {
    background: var(--bg-light);
    font-weight: 600;
  }
  
  /* Due dates - make them stand out */
  strong:has(+ em), p strong {
    color: var(--accent);
  }
  
  /* Print styles */
  @media print {
    body {
      padding: 0.5in;
      max-width: none;
      font-size: 10pt;
    }
    h1 {
      background: #1a1a2e !important;
      color: white !important;
      -webkit-print-color-adjust: exact;
      print-color-adjust: exact;
    }
    h3 {
      background: var(--bg-light) !important;
      -webkit-print-color-adjust: exact;
      print-color-adjust: exact;
    }
    hr {
      background: var(--primary) !important;
      -webkit-print-color-adjust: exact;
      print-color-adjust: exact;
    }
    a {
      color: var(--primary) !important;
      text-decoration: underline !important;
    }
    h1 { page-break-before: always; }
    h1:first-of-type { page-break-before: avoid; }
    h2, h3 { page-break-after: avoid; }
    pre, table, ul { page-break-inside: avoid; }
  }
</style>
STYLE

if [ $? -eq 0 ]; then
    echo "✅ HTML generated successfully: $HTML_OUTPUT"
    echo ""
    echo "📋 To create PDF with clickable links:"
    echo "   1. Open $HTML_OUTPUT in your browser"
    echo "   2. Press Cmd+P (or Ctrl+P)"
    echo "   3. Select 'Save as PDF'"
    echo "   4. ✓ Check 'Background graphics' for styling"
    echo ""
    
    # Try to open in default browser
    if command -v open &> /dev/null; then
        echo "🌐 Opening in browser..."
        open "$HTML_OUTPUT"
    fi
    
    exit 0
else
    echo "❌ HTML generation failed."
    exit 1
fi
