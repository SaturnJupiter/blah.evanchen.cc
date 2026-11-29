ASY_INPUTS := $(wildcard figures/*.asy)
SVG_OUTPUTS := $(ASY_INPUTS:.asy=.svg)

# Special case: figures for lights-out
LO_NAMES := grid press-1 1 2 3 4 5 6 7 8 9 puzzle puzzle-m2 sol-1 sol-2 sol-3 sol-4 arrow
LO_OUTPUTS := $(foreach n,$(LO_NAMES),figures/lights-out/lo-$(n).svg)

all: $(SVG_OUTPUTS) $(LO_OUTPUTS) blah.pdf html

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

figs: $(SVG_OUTPUTS) lights-out

lights-out: $(LO_OUTPUTS)

figures/%.svg: figures/%.asy
	cd figures; asy -f svg $(notdir $<) -o $(basename $(notdir $@))

$(LO_OUTPUTS) &: figures/lights-out/generate.py
	python3 $<

blah.pdf: blah.typ $(wildcard src/*.typ) $(SVG_OUTPUTS) $(LO_OUTPUTS)
	typst compile $<

# HTML edition (experimental Typst bundle export): one page per chapter in html/_site/
html: html/_site/index.html

html/_site/index.html: html/main.typ html/layout.typ html/style.css $(wildcard html/fonts/*) $(wildcard src/*.typ) $(wildcard media/*) $(SVG_OUTPUTS) $(LO_OUTPUTS)
	typst compile --root . --features html,bundle --format bundle html/main.typ html/_site

html/main.typ: blah.typ html/gen.py $(wildcard src/*.typ)
	python3 html/gen.py

html-watch: html/main.typ $(SVG_OUTPUTS) $(LO_OUTPUTS)
	typst watch --root . --features html,bundle --format bundle html/main.typ html/_site

.PHONY: all figs lights-out html html-watch install-evan
