# --ignore-system-fonts: use only fonts/ so the PDF is identical locally and in CI
# REVISION and DATE end up in the footer; CI overrides them: make REVISION=v2026.12
REVISION ?= $(shell git describe --tags --always --dirty 2>/dev/null || echo dev)
DATE ?= $(shell date +%Y-%m-%d)
# PHONE is optional and never committed: make PHONE="+34 600 000 000"
# With PHONE set, outputs get a -phone suffix so they never replace the public PDFs.
SUFFIX := $(if $(PHONE),-phone)
FLAGS := --font-path fonts --ignore-system-fonts --input revision=$(REVISION) --input date=$(DATE) \
	$(if $(PHONE),--input "phone=$(PHONE)")
LANGS := es en

.PHONY: all clean watch-es watch-en

all: $(LANGS:%=out/cristian-molina-cv-%$(SUFFIX).pdf)

# FORCE: always rebuild so the footer never shows a stale revision
out/cristian-molina-cv-%$(SUFFIX).pdf: cv-%.typ template.typ FORCE
	@mkdir -p out
	typst compile $(FLAGS) $< $@

# Live preview: recompiles on save (open the PDF in a viewer that auto-reloads)
watch-%:
	@mkdir -p out
	typst watch $(FLAGS) cv-$*.typ out/cristian-molina-cv-$*$(SUFFIX).pdf

clean:
	rm -rf out

FORCE:
