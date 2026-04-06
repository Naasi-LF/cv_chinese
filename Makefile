# LaTeX Resume Makefile
# Main file configuration
MAIN = deedy_resume-openfont
TEX = $(MAIN).tex
PDF = $(MAIN).pdf

# Compiler
LATEX = xelatex

# Default target
.PHONY: all
all: $(PDF)

# Compile PDF
$(PDF): $(TEX)
	$(LATEX) $(TEX)
	$(LATEX) $(TEX)

# Clean auxiliary files
.PHONY: clean
clean:
	rm -f *.aux *.log *.out *.toc *.lof *.lot *.fls *.fdb_latexmk *.synctex.gz

# Clean everything including PDF
.PHONY: cleanall
cleanall: clean
	rm -f $(PDF)

# View PDF (using default PDF viewer)
.PHONY: view
view: $(PDF)
	xdg-open $(PDF) 2>/dev/null || open $(PDF) 2>/dev/null || echo "Please open $(PDF) manually"

# Quick compile (single pass)
.PHONY: quick
quick:
	$(LATEX) $(TEX)

# Help
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  make          - Compile the resume (default)"
	@echo "  make quick    - Quick compile (single pass)"
	@echo "  make clean    - Remove auxiliary files"
	@echo "  make cleanall - Remove all generated files including PDF"
	@echo "  make view     - Open the PDF after compilation"
	@echo "  make help     - Show this help message"
