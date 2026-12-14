TARGET = andrew_borgman_cv

.PHONY: all clean open

all: $(TARGET).pdf

$(TARGET).pdf: $(TARGET).tex borgman-cv.cls
	pdflatex -interaction=nonstopmode -halt-on-error $(TARGET).tex
	pdflatex -interaction=nonstopmode -halt-on-error $(TARGET).tex
	@rm -f $(TARGET).aux $(TARGET).log $(TARGET).out

open: $(TARGET).pdf
	open $(TARGET).pdf

clean:
	rm -f *.aux *.log *.out *.fls *.fdb_latexmk *.synctex.gz
