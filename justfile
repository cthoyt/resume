clean: _clean _clean-pdf
    rm -rf ~/.data/resumator/Q47475003

_clean-pdf:
    rm -f *.pdf

_clean:
    rm -f *.aux
    rm -f *.bbl
    rm -f *.blg
    rm -f *.fdb_latexmk
    rm -f *.fls
    rm -f *.log
    rm -f *.out

lint:
    uvx ruff format .

build: clean
    uv run --script src/resumator/make_cv.py
    pdflatex -interaction=nonstopmode cv.tex
    pdflatex -interaction=nonstopmode main.tex
    pdflatex -interaction=nonstopmode funding.tex
    pdflatex -interaction=nonstopmode publications.tex
    just _clean
