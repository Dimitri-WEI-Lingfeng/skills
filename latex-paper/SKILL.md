---
name: latex-paper
description: Write and edit LaTeX academic papers with robust handling of long documents. Use this skill whenever the user explicitly asks to write, create, or edit content in LaTeX format - including academic papers, research articles, theses, dissertations, technical reports, or any document that needs LaTeX typesetting. Also trigger when users mention specific LaTeX document classes (article, report, book, IEEEtran, ACM), want to add sections to existing .tex files, or need to compile LaTeX to PDF. This skill prevents edit failures in long documents through chunked writing and smart editing strategies.
---

# LaTeX Academic Paper Writing

This skill helps you write and edit LaTeX academic papers efficiently, with special focus on handling long documents to avoid edit failures.

## Core Principles

### 1. Always Read Before Editing
Before making any modifications to an existing .tex file, ALWAYS read it first using the Read tool. This helps you:
- Understand the document structure
- Identify section boundaries
- Ensure your edits use sufficient context for unique matching
- Avoid edit failures from stale content

### 2. Chunked Writing Strategy
When creating new content, use the Write tool with these limits:
- Maximum 300 lines per write operation
- Maximum 12,000 characters per write operation

For documents exceeding these limits:
1. Write the first chunk (preamble + beginning sections)
2. Use Edit tool to append subsequent sections
3. Leave clear placeholder comments to mark where to continue

Example workflow for a long paper:
```latex
% First write (preamble + abstract + intro)
\documentclass{article}
...
\section{Introduction}
...
% PLACEHOLDER: Add methodology section here
\end{document}
```

Then use Edit to replace the placeholder with the next section.

### 3. Smart Editing Strategy
When editing existing content:
- Use large context windows (20-30 lines) for old_string to ensure uniqueness
- Include distinctive markers (section headers, equation labels, figure captions)
- If an edit fails, read the file again and use even more context

Bad (may not be unique):
```latex
old_string: "We propose a novel approach"
```

Good (unique with context):
```latex
old_string: "\section{Methodology}

We propose a novel approach to solve this problem by combining
deep learning with traditional optimization methods."
```

### 4. Section Organization
Organize papers using standard academic structure:
- Preamble (document class, packages, metadata)
- Abstract
- Introduction
- Related Work / Literature Review
- Methodology / Methods
- Results / Experiments
- Discussion
- Conclusion
- Acknowledgments (optional)
- References

Adapt section names based on the field and document type.

## Document Classes and Packages

### Common Document Classes
- `article` - Standard papers, short reports
- `report` - Longer documents with chapters
- `book` - Books, theses
- `IEEEtran` - IEEE conference/journal papers
- `acmart` - ACM conference/journal papers
- `elsarticle` - Elsevier journals
- `springer` - Springer journals

### Essential Packages
Always include these unless the user specifies otherwise:
```latex
\usepackage[utf8]{inputenc}  % UTF-8 encoding
\usepackage[T1]{fontenc}      % Font encoding
\usepackage{amsmath,amssymb}  % Math symbols
\usepackage{graphicx}         % Images
\usepackage{cite}             % Citations
\usepackage{hyperref}         % Hyperlinks
```

### Field-Specific Packages
Add based on content:
- **Computer Science**: `algorithm2e`, `listings`, `tikz`
- **Mathematics**: `amsthm`, `mathtools`, `thmtools`
- **Physics**: `physics`, `siunitx`, `braket`
- **Tables**: `booktabs`, `multirow`, `longtable`

## Bibliography Management

### Using BibTeX
1. Create a separate .bib file (e.g., `references.bib`)
2. In the .tex file, add before `\end{document}`:
```latex
\bibliographystyle{plain}  % or ieeetr, acm, etc.
\bibliography{references}
```

### Citation Commands
- `\cite{key}` - Basic citation [1]
- `\citep{key}` - Parenthetical (Author, Year) - requires natbib
- `\citet{key}` - Textual Author (Year) - requires natbib

### Common Bibliography Styles
- `plain` - Numbered, sorted alphabetically
- `ieeetr` - IEEE style, numbered by appearance
- `acm` - ACM style
- `apalike` - APA-like style
- `alpha` - Alphabetic labels [ABC23]

## Compilation Workflow

After creating or modifying .tex files, compile using MacTeX:

```bash
# Basic compilation
pdflatex paper.tex

# With bibliography (run sequence)
pdflatex paper.tex
bibtex paper
pdflatex paper.tex
pdflatex paper.tex

# Clean auxiliary files after compilation
rm -f *.aux *.log *.bbl *.blg *.out *.toc
```

Always run the full sequence when bibliography is present. The multiple pdflatex runs resolve cross-references and citations.

## Workflow Examples

### Creating a New Paper from Scratch

1. **Ask about requirements**:
   - Document class and format requirements
   - Field/discipline (affects packages and structure)
   - Approximate length
   - Bibliography style

2. **Create the main .tex file**:
   - Write preamble and document structure
   - If long, use chunked approach
   - Add section placeholders

3. **Create .bib file** (if needed):
   - Add bibliography entries
   - Use consistent citation keys

4. **Compile**:
   - Run pdflatex + bibtex sequence
   - Check for errors
   - Show PDF location to user

### Adding Content to Existing Paper

1. **Read the file** to understand structure
2. **Identify insertion point**:
   - Find the section or location
   - Note surrounding context
3. **Use Edit with large context**:
   - Include section header and distinctive text
   - Replace or append new content
4. **Recompile** to verify

### Modifying Existing Content

1. **Read the file** to see current content
2. **Locate the exact text** to modify
3. **Use Edit with 20-30 lines of context**:
   - Include section boundaries
   - Include distinctive elements (equations, citations)
4. **Recompile** and verify

## Error Handling

### Common LaTeX Errors

**Undefined control sequence**:
- Missing package (add to preamble)
- Typo in command name

**Missing $ inserted**:
- Math mode error
- Use `$...$` for inline math, `\[...\]` for display math

**File not found**:
- Check image paths
- Ensure .bib file exists

**Citation undefined**:
- Run bibtex
- Check citation keys match .bib entries

### Edit Failures

If Edit tool fails:
1. Read the file again (content may have changed)
2. Use more context in old_string (30-40 lines)
3. Include unique markers (section headers, labels)
4. As last resort, rewrite the entire section using Write

## Best Practices

1. **Start simple**: Create basic structure first, then add complexity
2. **Compile frequently**: Catch errors early
3. **Use labels**: `\label{sec:intro}`, `\label{fig:results}` for cross-references
4. **Comment your code**: Use `%` for notes and TODOs
5. **Separate concerns**: Keep .tex, .bib, and figures organized
6. **Version control friendly**: One sentence per line makes diffs clearer

## File Organization

Recommended structure for complex papers:
```
paper/
├── main.tex           # Main document
├── references.bib     # Bibliography
├── sections/          # Optional: split sections
│   ├── intro.tex
│   ├── methods.tex
│   └── results.tex
└── figures/           # Images and plots
    ├── architecture.pdf
    └── results.png
```

For simple papers, a single .tex file is fine.

## Quick Reference: Common Commands

### Document Structure
```latex
\section{Title}
\subsection{Subtitle}
\subsubsection{Subsubtitle}
\paragraph{Paragraph title}
```

### Math
```latex
$E = mc^2$                    % Inline
\[E = mc^2\]                  % Display
\begin{equation}              % Numbered equation
  E = mc^2
  \label{eq:einstein}
\end{equation}
```

### Figures
```latex
\begin{figure}[htbp]
  \centering
  \includegraphics[width=0.8\textwidth]{figure.pdf}
  \caption{Caption text}
  \label{fig:example}
\end{figure}
```

### Tables
```latex
\begin{table}[htbp]
  \centering
  \caption{Table caption}
  \label{tab:results}
  \begin{tabular}{lcc}
    \toprule
    Method & Accuracy & Time \\
    \midrule
    Ours & 95\% & 10s \\
    Baseline & 90\% & 15s \\
    \bottomrule
  \end{tabular}
\end{table}
```

### Lists
```latex
\begin{itemize}
  \item First item
  \item Second item
\end{itemize}

\begin{enumerate}
  \item First
  \item Second
\end{enumerate}
```

## Summary

Remember the key strategies to avoid edit failures:
1. Always read before editing
2. Use chunked writes for long documents
3. Use large context for edits
4. Compile frequently to catch errors
5. Organize content by sections

When in doubt, prefer creating new content with Write over risky edits. It's better to be safe and methodical than to fail and have to retry.
