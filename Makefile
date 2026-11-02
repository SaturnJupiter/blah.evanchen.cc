ASY_INPUTS := $(wildcard figures/*.asy)
SVG_OUTPUTS := $(ASY_INPUTS:.asy=.svg)

all: $(SVG_OUTPUTS) blah.pdf

TYPST_PACKAGE_PATH ?= $(shell typst info -f yaml | sed -n 's/^  package-path: //p')
EVAN_VERSION := 1.0.0
EVAN_URL := https://raw.githubusercontent.com/vEnhance/dotfiles/main/local/share/typst/packages/local/evan/$(EVAN_VERSION)
EVAN_FILES := typst.toml evan.typ template/main.typ
EVAN_DEST := $(TYPST_PACKAGE_PATH)/local/evan/$(EVAN_VERSION)

install-evan:
	@test -n "$(TYPST_PACKAGE_PATH)" || { echo "Typst package path couldn't be found!" >&2; exit 1; }
	@for f in $(EVAN_FILES); do \
		curl -fsSL --create-dirs -o "$(EVAN_DEST)/$$f" "$(EVAN_URL)/$$f" || exit 1; \
	done
	@echo "I've installed @local/evan:$(EVAN_VERSION) to $(EVAN_DEST)"

figs: $(SVG_OUTPUTS)

figures/%.svg: figures/%.asy
	cd figures; asy -f svg $(notdir $<) -o $(basename $(notdir $@))

blah.pdf: blah.typ $(wildcard src/*.typ) $(SVG_OUTPUTS)
	typst compile $<

.PHONY: all figs install-evan
