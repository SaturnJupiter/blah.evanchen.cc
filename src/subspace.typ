#import "@local/evan:1.0.0":*

= Spans and subspaces

== [TEXT] Subspaces

In general, when a vector space lives inside a bigger one, we use the word "subspace"

#definition(title: [Definition: Subspace])[
  Let $V$ be a vector space.
  A *subspace* $V'$ of $V$ is a vector space $V'$
  such that every element of $V'$ is also an element of $V$.
]


Given a vector space, many other vector spaces live inside it.
This short chapter will introduce the words we use to describe them,
but otherwise be rather boring.

#example(title: [Example: Subspaces of polynomial])[
  Let $V = { a x^2 + b x + c | a,b,c in RR }$.
  The following are examples of subspaces of $V$:

  - The subset of polynomials in $V$ that are even (that is, $b=0$).
  - The subset of polynomials in $V$ that are divisible by $x-3$.
  - The subset of polynomials in $V$ which have $x = 2+i$ as a root.
    (Here $i=sqrt(-1)$.)
]

#exer[
  Show that the subspaces in the previous example have dimension $2$, $2$, $1$, respectively.
]

#example(title: [Example: Subspaces of $RR^n$])[
  Let $V = RR^n$.
  The set of vectors $⟨x_1, ..., x_n⟩$ for which $x_1 + ... + x_n = 0$
  is also a subspace of $V$.
]

#exer[
  Show that this subspace has dimension $n-1$.
]

== [TEXT] Spans

Earlier, we referred to the concept that a set of vectors can be spanning.
We can generalize this as follows:

#definition(title: [Definition: Span of a set])[
  Let $V$ be a vector space and $S$ be any subset of vectors of $V$ (possibly infinite).
  The *span* of $S$, denoted $op("span")(S)$,
  consists of any vector that can be written as a linear combination of vectors in $S$.
]
By definition, a span always contains $bf(0)$.
Colloquially, the way you should think of this in your head is:
#align(center)[
  "$op("span")(S)$ is anything you can make out of $S$".
]
In particular, a set $S$ of vectors is _spanning_ if $op("span")(S) = V$ is the whole space.
So the span measures how much you can make out of $S$.

The first thing you should know about spans is this:

#propn[
  For any set $S$, $op("span")(S)$ is a subspace of $V$.
]

#exer[Prove this.]

Conversely, if $V'$ is a subspace of $V$, and $bf(v)_1$, ..., $bf(v)_k$ form a basis of $V'$,
then it's also true that
$ V' = op("span")(bf(v)_1, ..., bf(v)_k). $
So spans and subspaces are two ways of expressing the same idea.

#todo[provide examples]

== [TEXT] Completion of bases

Subspaces behave nicely with respect to bases.

#thm[Basis completion][
  Let $V$ be an $n$-dimensional space.
  Let $V'$ be a $k$-dimensional subspace of $V$, with basis $bf(v)_1$, ..., $bf(v)_k$.
  Then we can choose $n-k$ additional vectors $bf(v)_(k+1)$, ..., $bf(v)_n$ in $V$
  such that the $n$ vectors collectively form a basis of $V$.
] <thm-basis-completion>

#todo[prove this]

== [EXER] Exercises

#exer[
  Let $V$ be a vector space and $S$ a subset of $V$ (not necessarily finite).
  Make sense of the following statement, and prove it:

  #align(center)[
    "$S$ is a subspace of $V$ if and only if $op("span")(S) = S$".
  ]
]
