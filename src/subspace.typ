#import "@local/evan:1.0.0":*

= Spans and subspaces

== [TEXT] Subspaces and picking convenient bases

#definition(title: [Definition: Subspace])[
  Let $V$ be a vector space.
  A *subspace* $W$ of $V$ is a vector space $W$
  such that every element of $W$ is also an element of $V$.
]

#example(title: [Spans])[
  Let $V$ be a vector space and $bf(v)_1$, ..., $bf(v)_m$ be any vectors of $V$.
  The *span* of these vectors is defined as the set
  $ {a_1 bf(v)_1 + dots.c + a_m bf(v)_m | a_1, ..., a_m in RR}. $
  Note that it is a subspace of $V$ as well!
]
#exer[
  Why is $bf(0)$ an element of the above example?
  In general, why must any subspace contain $bf(0)$?
]

Subspaces behave nicely with respect to bases.
#thm[Basis completion][
  Let $V$ be an $n$-dimensional space, and $V'$ a subspace of $V$.
  Then
  #set enum(numbering: "(a)")
  + $V'$ is also finite-dimensional.
  + If $bf(v)_1$, ..., $bf(v)_m$ is a basis of $V'$, then there exist
    $bf(v)_(m+1)$, ..., $bf(v)_n$ in $V$ such that
    $bf(v)_1$, ..., $bf(v)_n$ is a basis of $V$.
] <thm-basis-completion>
#proof[
  Omitted, since it is intuitive and the proof is not that enlightening.
  (However, we will use this result repeatedly later on,
  so do take the time to internalize it now.)
]
