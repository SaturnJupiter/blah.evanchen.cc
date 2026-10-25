ASY_INPUTS := $(wildcard figures/*.asy)
SVG_OUTPUTS := $(ASY_INPUTS:.asy=.svg)

all: $(SVG_OUTPUTS) blah.pdf

figs: $(SVG_OUTPUTS)

figures/%.svg: figures/%.asy
	cd figures; asy -f svg $(notdir $<) -o $(basename $(notdir $@))

blah.pdf: blah.typ $(wildcard src/*.typ) $(SVG_OUTPUTS)
	typst compile $<
