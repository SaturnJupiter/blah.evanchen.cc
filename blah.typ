#import "@local/evan:1.0.0":*
#let epigraph(quote_text, attribution: none) = {
  set text(size: 10pt)
  pad(left: 35%)[
    #emph(quote_text)
    #line(length: 100%)
    #if attribution != none { align(right)[--- #attribution] }
  ]
}

#show: evan.with(
  title: [Basic Linear Algebra Handbook],
  author: "Evan Chen",
  date: datetime.today(),
  report-style: true,
)

#todo[cover artwork]

#image("figures/lovevectors.png")

#pagebreak()

#toc

#pagebreak()

#include "src/preface.typ"
#pagebreak()

#include "src/orientation.typ"
#pagebreak()

#part[Phase I: Vector spaces and linear maps]
#include "src/vspace.typ"
#pagebreak()

#include "src/subspace.typ"
#pagebreak()

#include "src/vspace2.typ"
#pagebreak()

#include "src/linmap.typ"
#pagebreak()

#include "src/directsum.typ"
#pagebreak()

#part[Phase II: Properties of linear maps]
#include "src/dets.typ"
#pagebreak()

#include "src/eigen.typ"
#pagebreak()

#include "src/jordan.typ"
#pagebreak()

#include "src/echelon.typ"
#pagebreak()

#part[Phase III: Normed vector spaces]
#include "src/dot.typ"
#pagebreak()

#include "src/rowspace.typ"
#pagebreak()

#include "src/orthog.typ"
