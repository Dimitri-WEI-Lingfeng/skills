#!/bin/bash
# LaTeX compilation script with bibliography support
# Usage: ./compile_latex.sh <filename.tex> [--clean]

set -e

if [ $# -eq 0 ]; then
    echo "Usage: $0 <filename.tex> [--clean]"
    exit 1
fi

TEXFILE="$1"
BASENAME="${TEXFILE%.tex}"
CLEAN_AFTER=false

if [ "$2" == "--clean" ]; then
    CLEAN_AFTER=true
fi

# Check if file exists
if [ ! -f "$TEXFILE" ]; then
    echo "Error: File $TEXFILE not found"
    exit 1
fi

# Check if MacTeX is installed
if ! command -v pdflatex &> /dev/null; then
    echo "Error: pdflatex not found. Please install MacTeX."
    exit 1
fi

echo "Compiling $TEXFILE..."

# First pass
echo "Running pdflatex (1/3)..."
pdflatex -interaction=nonstopmode "$TEXFILE" > /dev/null 2>&1 || {
    echo "Error in first pdflatex pass. Check the .log file for details."
    cat "${BASENAME}.log" | grep -A 5 "^!"
    exit 1
}

# Check if .bib file exists and run bibtex
if [ -f "${BASENAME}.bib" ] || grep -q "\\bibliography{" "$TEXFILE"; then
    if [ -f "${BASENAME}.aux" ]; then
        echo "Running bibtex..."
        bibtex "$BASENAME" > /dev/null 2>&1 || {
            echo "Warning: bibtex encountered errors (this may be OK if no citations yet)"
        }

        # Second pass
        echo "Running pdflatex (2/3)..."
        pdflatex -interaction=nonstopmode "$TEXFILE" > /dev/null 2>&1

        # Third pass
        echo "Running pdflatex (3/3)..."
        pdflatex -interaction=nonstopmode "$TEXFILE" > /dev/null 2>&1
    fi
else
    echo "No bibliography found, skipping bibtex..."
fi

# Clean auxiliary files if requested
if [ "$CLEAN_AFTER" = true ]; then
    echo "Cleaning auxiliary files..."
    rm -f "${BASENAME}.aux" "${BASENAME}.log" "${BASENAME}.bbl" \
          "${BASENAME}.blg" "${BASENAME}.out" "${BASENAME}.toc" \
          "${BASENAME}.lof" "${BASENAME}.lot"
fi

if [ -f "${BASENAME}.pdf" ]; then
    echo "✓ Compilation successful: ${BASENAME}.pdf"
    exit 0
else
    echo "✗ Compilation failed. Check ${BASENAME}.log for errors."
    exit 1
fi
