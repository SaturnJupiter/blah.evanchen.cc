#import "@local/evan:1.0.0":*

= Linear maps <ch-linmap>

#danger[
  *THIS CHAPTER HAS NOT BEEN WRITTEN YET.*
  For now, this is just a dump of loosely corresponding content from Napkin/LAMV.
]

Up until now we have looked only at individual vector spaces in isolation.
We now study how different vector spaces talk to each other.

== Definition and examples <sec-linmap-def>

#defn[Linear map][
  Let $V$ and $W$ be vector spaces.
  A *linear map* is a function $T : V -> W$ satisfying two axioms:

  - We have $T(bf(v)_1 + bf(v)_2) = T(bf(v)_1) + T(bf(v)_2)$
    for any $bf(v)_1, bf(v)_2 in V$.
  - For any $c in RR$ and $bf(v) in V$, $T(c dot bf(v)) = c dot T(bf(v))$.
]

Other words for "map" include "mapping", "operator", "transform",
"transformation", "function", and "morphism"; we draw no distinction between them.
If $T(bf(v)) = bf(w)$, we can also write $bf(v) |-> bf(w)$,
particularly if we don't want to bother naming $T$.

Let's start with some examples in $RR^2$.

#example(title: [Examples of linear transformations])[
  The following are all linear transformations from $RR^2$ to $RR^2$:

  - The constant function where $bf(v) |-> bf(0)$.
  - Projection onto the $x$-axis: $⟨x,y⟩ |-> ⟨x,0⟩$.
  - Rotation by an angle.
  - Reflection across a line.
  - Projection onto the line $y = x$.
  - The formula
    $ vec(x,y) |-> vec(x+2y,3x+4y) $
    is a linear transformation.
    (If you've seen matrix multiplication before,
    you may recognize this as multiplication by the matrix $mat(1,2;3,4)$.)
]

Here are some more general ones:

#example(title: [Examples of linear maps])[
  - $RR^3 -> RR$ by $⟨a, b, c⟩ |-> 4a + 2b + c$.
  - $RR^3 -> PP_2$ by $⟨a, b, c⟩ |-> a x^2 + b x + c$.
  - $PP_2 -> RR$ by $a x^2 + b x + c |-> 9a + 3b + c$, that is, "evaluation at $3$".
]
#exer[
  Show that if $T : V |-> W$ is a linear map then $T(bf(0)) = bf(0)$ in any linear transformation.
]

*More broadly, pretty much every operator you'll meet in this book is linear.*
We won't have any practical use of maps that aren't linear.

== Linear maps are determined by a basis <sec-lintransf-def>

The important principle to understand is that if you know the values of a transformation $T$
at enough points, you can recover the rest.

Here's an easy example to start:

#ques[
  If $T : RR^2 -> RR^2$ is a linear transform and it's given that
  $ T( vec(3,4) ) = vec(pi, 9) " and " T( vec(100, 100) ) = vec(0, 12) $
  what are the vectors for $T( vec(103,104) )$ and $T( vec(203, 204) )$?
]
#soln[
  $
  T( vec(103,104) ) = vec(pi, 9) + vec(0, 12) = vec(pi, 21) \
  T( vec(203,204) ) = vec(pi, 9) + 2 vec(0, 12) = vec(pi, 33). #qedhere
  $
]

Here's another example.
#ques[
  If $T : RR^2 -> RR^2$ is a linear transform and it's given that
  $ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4) $
  what is $T( vec(50, 70) )$?
] <qn-1234-50-70>
#soln[
  $ T( vec(50, 70) ) = 50 vec(1,3) + 70 vec(2,4) = vec(190, 430). #qedhere $
]

More generally, the second question shows that if you know
$T( vec(1,0) )$ and $T( vec(0,1) )$
you ought to be able to _calculate_ the output of $T$ at any other vector like $vec(50,70)$:
$ T( vec(a,b) ) = a T( vec(1,0) ) + b T( vec(0,1) ). $

More generally, from understanding the solution to the above two questions,
you should understand the following important statement that we'll use over and over.

#idea[
  Let $T : RR^n -> RR^m$ be a linear transformation.
  If you know the outputs $T$ on a basis,
  then you can deduce the value of $T$ at any other input.
]

Let's make sure you understand this principle well.
#exer[
  hi
]

== Kernels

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

== Rank <sec-rank>

== $star.filled$ A cute application: Lagrange interpolation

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

== Exercises

General hint:
@thm-linear-map-basis will be your best friend
for many of these problems.

#prob[
  Let $T : RR^2 -> RR^2$ be the linear map that rotates each vector in $RR^2$
  by $30 degree$ counterclockwise about the origin,
  then reflects around the line $y = x$.
  Write $T$ as a $2 times 2$ matrix.
] <exer-matrix-rotrefl>

#prob[
  Let $V$ and $W$ be finite-dimensional vector spaces
  with nonzero dimension, and consider linear maps $T : V -> W$.
  Complete the following table by writing
  "sometimes", "always", or "never" for each entry.
  #align(center, table(
    columns: 4,
    [], [$T$ injective], [$T$ surjective], [$T$ isomorphism],
    [If $dim V > dim W$...], [], [], [],
    [If $dim V = dim W$...], [], [], [],
    [If $dim V < dim W$...], [], [], [],
  ))
] <prob-injective-table>

#prob[Equal dimension vector spaces are usually isomorphisms][
  Let $V$ and $W$ be finite-dimensional vector
  spaces with $dim V = dim W$.
  Prove that for a map $T : V -> W$,
  the following are equivalent:
  - $T$ is injective,
  - $T$ is surjective,
  - $T$ is bijective.
] <prob-equal-dimension>

#prob[Multiplication by $sqrt(5)$][
  Let $V = QQ[sqrt(5)] = {a + b sqrt(5)}$
  be a two-dimensional $QQ$-vector space,
  and fix the basis ${1, sqrt(5)}$ for it.
  Write down the $2 times 2$ matrix with rational coefficients
  that corresponds to multiplication by $sqrt(5)$.
]

#prob[Putnam 2003][
  Do there exist polynomials $a(x)$, $b(x)$, $c(y)$, $d(y)$ such that
  $ 1 + x y + (x y)^2 = a(x) c(y) + b(x) d(y) $
  holds identically?
]

#prob[TSTST 2014][
  Let $P(x)$ and $Q(x)$ be arbitrary polynomials with real coefficients,
  and let $d$ be the degree of $P(x)$.
  Assume that $P(x)$ is not the zero polynomial.
  Prove that there exist polynomials $A(x)$ and $B(x)$ such that
  #set enum(numbering: "(i)")
  + Both $A$ and $B$ have degree at most $d/2$,
  + At most one of $A$ and $B$ is the zero polynomial,
  + $P$ divides $A + Q dot B$.
]

#prob[Idempotents are projection maps][
  Let $P : V -> V$ be a linear map,
  where $V$ is a vector space
  (not necessarily finite-dimensional).
  Suppose $P$ is *idempotent*,
  meaning $P(P(bf(v))) = P(bf(v))$ for each $bf(v) in V$,
  or equivalently $P$ is the identity on its image.
  Prove that $ V = ker P plus.o op("im") P. $
  Thus we can think of $P$ as _projection_
  onto the subspace $op("im") P$.
] <prob-idempotent>
