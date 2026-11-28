#!/usr/bin/env bash
pushd class_notes
rm -f *.aux *.bbl *.blg *.dvi *.log
for FILE in *.tex; do 
	pdflatex "$FILE"; 
	bibtex "${FILE%.*}" ;
	pdflatex "$FILE"; 
	pdflatex "$FILE"; 
done
rm -f *.aux *.bbl *.blg *.dvi *.log
popd