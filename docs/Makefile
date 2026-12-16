# Massatiedonsiirto-ohje: PDF (pandoc + xelatex) ja HTML (index.html).
#   make          -> molemmat
#   make pdf      -> massatiedonsiirto.pdf
#   make html     -> index.html
#   make publish DOCS=/polku/digiretki_to_lipas/docs  -> kopioi GitHub Pagesiin
# Tarvitaan: pandoc 3, xelatex, drawio (kaavio), inkscape (kansikuva).

SRC    := massatiedonsiirto.md
FILTER := ohje.lua
IMAGES := $(wildcard kuvat/*.png)

all: pdf html
pdf: massatiedonsiirto.pdf
html: index.html
.PHONY: all pdf html publish

massatiedonsiirto.pdf: $(SRC) $(FILTER) kuvat/prosessi.pdf kuvat/digiretki_banner.pdf $(IMAGES)
	pandoc $< -o $@ --lua-filter=$(FILTER) --pdf-engine=xelatex

index.html: $(SRC) $(FILTER) style.css kuvat/prosessi.svg kuvat/digiretki_banner.svg $(IMAGES)
	pandoc $< -o $@ --lua-filter=$(FILTER) --standalone --toc --css=style.css \
	  -V pagetitle="Retkeilykohteiden massatiedonsiirto Lipakseen"

# Kaavio muokataan draw.io:lla: kuvat/prosessi.drawio
kuvat/prosessi.pdf: kuvat/prosessi.drawio
	drawio -x -f pdf --crop -o $@ $< --no-sandbox
kuvat/prosessi.svg: kuvat/prosessi.drawio
	drawio -x -f svg -o $@ $< --no-sandbox

# Kansikuvan SVG tehdään skriptillä vain Digiretki-työkansiossa (Seafilen
# mainoskuvasta); muualla käytetään valmista kuvat/digiretki_banner.svg-tiedostoa.
ifneq ($(wildcard ../scripts/make_banner.py),)
kuvat/digiretki_banner.svg: ../scripts/make_banner.py
	python3 -I $< $@
endif
kuvat/digiretki_banner.pdf: kuvat/digiretki_banner.svg
	inkscape $< --export-type=pdf --export-filename=$@

PUBLISH_FILES := $(SRC) $(FILTER) style.css Makefile massatiedonsiirto.pdf index.html
publish: all
	test -n "$(DOCS)"
	mkdir -p $(DOCS)/kuvat
	cp $(PUBLISH_FILES) $(DOCS)/
	cp kuvat/*.png kuvat/*.svg kuvat/*.pdf kuvat/*.drawio $(DOCS)/kuvat/
	touch $(DOCS)/.nojekyll
