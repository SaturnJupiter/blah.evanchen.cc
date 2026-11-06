# Basic Linear Algebra Handbook (BLAH)

BLAH is a basic linear algebra textbook aimed at prospective undergraduate math majors.

> [!CAUTION]
> This is a work in progress and most chapters are not written yet.
> You probably don't want to use it in production for a while.

## Download link

The outputted textbook can be downloaded at the following link:

> <https://web.evanchen.cc/textbooks/blah.pdf>

## Status

- Phase I has a skeleton written out.
- Phase II, III, IV are not started yet.

## Technical details

### Dependencies

- [Typst](https://typst.app)
- [Asymptote](https://github.com/vectorgraphics/asymptote/), for figures.
- evan.typ from [vEnhance/dotfiles](https://github.com/vEnhance/dotfiles).
  We provide `make install-evan` to download that.

### Build

`make all`

### AI usage declaration

Claude was used for the following purposes:

- The Python script [`lo-generate.py`](figures/lights-out/generate.py),
  which generated the figures in the "Lights Out"
- Maintaining [`Makefile`](Makefile).
- Mechanical reformatting and refactoring.
  Examples of the kinds of things this entails:

  - "Please replace `chevron.l` and `chevron.r` with `⟨` and `⟩`"
  - "Convert this LaTeX content from Napkin into Typst"
  - "Please refactor the notation to always use bold lowercase letters for vectors"
- Proofreading (e.g., "please look for typos and errors").
  - OK actually I haven't done this yet but I imagine I will at some point

The actual content is human-written.
