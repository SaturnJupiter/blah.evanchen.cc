#import "@local/evan:1.0.0":*

= Rank <ch-rank>

#danger[
  *THIS CHAPTER HAS NOT BEEN WRITTEN YET.*
  For now, this is just a dump of loosely corresponding content from Napkin/LAMV.
]

== [TEXT] Kernels and rank-nullity

#example(title: [Kernels])[
  The *kernel* of a map $T : V -> W$ (written $ker T$) is
  the set of $bf(v) in V$ such that $T(bf(v)) = bf(0)$.
  It is a subspace of $V$, since it's closed under addition and scaling (why?).
]

#todo[Define the image $op("im") T$ alongside the kernel.]

A very common use case is picking a convenient basis for a map $T$.
#thm[Picking a basis for linear maps][
  Let $T : V -> W$ be a map of finite-dimensional vector spaces,
  with $n = dim V$, $m = dim W$.
  Then there exists a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$
  and a basis $bf(w)_1$, ..., $bf(w)_m$ of $W$,
  as well as a nonnegative integer $k$, such that
  $
    T(bf(v)_i) = cases(
      bf(w)_i & "if" i <= k,
      bf(0) & "if" i > k.
    )
  $
  Moreover $dim ker T = n - k$ and $dim op("im") T = k$.
] <thm-linear-map-basis>
#proof[Sketch of proof][
  You might like to try this one yourself before reading on:
  it's a repeated application of @thm-basis-completion.

  Let $ker T$ have dimension $n - k$.
  We can pick $bf(v)_(k+1)$, ..., $bf(v)_n$ a basis of $ker T$.
  Then extend it to a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$.
  The map $T$ is injective over the span of $bf(v)_1$, ..., $bf(v)_k$
  (since only $bf(0)$ is in the kernel) so its images in $W$ are linearly independent.
  Setting $bf(w)_i = T(bf(v)_i)$ for each $i$,
  we get some linearly independent set in $W$.
  Then extend it again to a basis of $W$.
]

This theorem is super important,
not only because of applications but also
because it will give you the right picture in your head
of how a linear map is supposed to look.
I'll even draw a cartoon of it to make sure you remember:

#figure(
  image("../figures/linmap-basis.svg", width: auto),
  caption: [The picture of a linear map $T : V -> W$ in a convenient basis.],
) <fig-linmap-basis>

In particular, for $T : V -> W$,
one can write $V = ker T plus.o V'$,
so that $T$ annihilates its kernel while sending $V'$
to an isomorphic copy in $W$.

A corollary of this (which you should have expected anyways)
is the so called rank-nullity theorem.
#thm[Rank-nullity theorem][
  Let $V$ and $W$ be finite-dimensional vector spaces.
  If $T : V -> W$, then
  $ dim V = dim ker T + dim op("im") T. $
] <thm-rank-nullity>
#exer[
  Conclude the rank-nullity theorem from @thm-linear-map-basis.
]

== [SIDENOTE] A cute application: Lagrange interpolation

Here's a cute application#footnote[Source: Communicated to me
by Joe Harris at the first Harvard-MIT Undergraduate Math Symposium.]
of linear algebra to a theorem from high school.
#thm[Lagrange interpolation][
  Let $x_1$, ..., $x_(n+1)$ be distinct real numbers
  and $y_1$, ..., $y_(n+1)$ any real numbers.
  Then there exists a _unique_
  polynomial $P$ of degree at most $n$
  such that $ P(x_i) = y_i $ for every $i$.
]
When $n = 1$ for example, this loosely
says there is a unique line joining two points.
#proof[
  The idea is to consider the vector space $V$
  of polynomials with degree at most $n$,
  as well as the vector space $W = RR^(n+1)$.
  #exer[
    Check that $dim V = n + 1 = dim W$.
    This is easiest to do if you pick a basis for $V$,
    but you can then immediately forget about the basis
    once you finish this exercise.
  ]
  Then consider the linear map $T : V -> W$ given by
  $ P |-> ⟨P(x_1), ..., P(x_(n+1))⟩. $
  This is indeed a linear map because,
  well, $T(P + Q) = T(P) + T(Q)$ and $T(c P) = c T(P)$.
  It also happens to be injective: if $P in ker T$,
  then $P(x_1) = dots.c = P(x_(n+1)) = 0$,
  but $deg P <= n$ and so $P$ can only be the zero polynomial.

  So $T$ is an injective map between vector spaces of the same dimension.
  Thus it is actually a bijection by @prob-equal-dimension, which is exactly what we wanted.
]
