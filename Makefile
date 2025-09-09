# Simple Makefile for LaTeX build

LATEX=pdflatex
BIBTEX=bibtex

all: main.pdf

main.pdf: main.tex references.bib sections/*.tex figs/*
	$(LATEX) main.tex
	$(BIBTEX) main
	$(LATEX) main.tex
	$(LATEX) main.tex

clean:
	rm -f *.aux *.bbl *.blg *.log *.out *.toc *.lof *.lot *.fls *.fdb_latexmk main.pdf
