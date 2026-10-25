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

#pagebreak()

#toc

#pagebreak()

#include "src/preface.typ"
#pagebreak()

#include "src/vspace.typ"
#include "src/linmap.typ"
#include "src/dets.typ"
#include "src/eigen.typ"
#include "src/echelon.typ"
#include "src/dot.typ"
#include "src/orthog.typ"
