#import "@local/evan:1.0.0":*

= Linear maps <ch-linmap>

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
  Let $T colon RR^3 -> RR^2$ be a linear map for which
  $T(bf(e)_1) = ⟨1,3⟩$, $T(bf(e)_2) = ⟨5,7⟩$ and  $T(bf(e)_3) = ⟨9,11⟩$.
  Find nonzero integers $a$, $b$, $c$ such that $T(⟨a,b,c⟩) = bf(0)$.
]

== Composing linear maps <sec-lin-compose>

#todo[write this]

#propn[
  If $T : V -> W$ and $S : W -> X$ are linear maps, then $S compose T : V -> X$ is a linear map.
]

== Example: repeatedly applying a map $T$

#todo[write this]

== Kernels and images

Suppose $T : V -> W$ is a linear map.
There are two important subspaces associated to $T$ we'll define now.

#defn[Kernel][
  Let $T : V -> W$ be a linear map.
  - The *kernel* of $T$, denoted $ker T$, is the subspace of $V$ defined by
    $ ker T := { bf(v) in V | T(bf(v)) = bf(0) }. $
    The kernel is also called the _nullspace_,
    but we will never use this term.
    (I've never heard a serious mathematician use this term.)

  - The *image* or *column space* of $T$, denoted $im T$, is the subspace of $W$ defined by
    $ im T := { T(bf(v)) | bf(v) in V }. $
    (We explain why the name "column space" makes sense in the next chapter.)
]

#exer[Verify that these are indeed subspaces.]

#todo[write a LOT of examples]

The theorem @thm-linear-map-basis gives a picture @fig-linmap-basis
that shows how you can think about how this.

#thm[Picking a basis for linear maps][
  Let $T : V -> W$ be a map of finite-dimensional vector spaces,
  with $n = dim V$, $m = dim W$.
  Then there exists a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$
  and a basis $bf(w)_1$, ..., $bf(w)_m$ of $W$,
  as well as an integer $0 <= k <= min(m,n)$, such that
  $
    T(bf(v)_i) = cases(
      bf(w)_i & "if" i <= k,
      bf(0) & "if" i > k.
    )
  $
  In particular, $dim ker T = n - k$ and $dim op("im") T = k$.
] <thm-linear-map-basis>

@thm-linear-map-basis is ultra important and forms the foundation for our study of $T$.
I'll even draw a cartoon of it to make sure you remember.

#figure(
  image("/figures/linmap-basis.svg", width: auto),
  caption: [The picture of a linear map $T : V -> W$ in a convenient basis.],
) <fig-linmap-basis>

#proof[of @thm-linear-map-basis][
  Let $ker T$ have dimension $n - k$.
  We can pick $bf(v)_(k+1)$, ..., $bf(v)_n$ a basis of $ker T$.
  Then extend it to a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$.

  I claim that $bf(w)_1 = T(bf(v)_1)$, $bf(w)_2 = T(bf(v)_2)$,
  ..., $bf(w)_k = T(bf(v)_k)$ are linearly dependent.
  Indeed, if there was some linear dependence between them, we would get
  $ bf(0) = sum_(i=1)^k a_i T(bf(v)_i)
    = T( sum_(i=1)^k a_i bf(v)_i ) $
  which would mean that the vector $sum_(i=1)^k a_i bf(v)_i$ was in $ker T$.
  But we chose $ker T$ is the span of the _other_ basis vectors $bf(v)_(k+1)$, ..., $bf(v)_n$
  so this could only happen if all $a_i$ were $0$.

  Hence, $bf(w)_i$ are linearly independent in $V$.
  By definition, they also span the subspace $im T$ of $W$,
  and we can complete it to a basis of $W$.
]

== Rank <sec-rank>

The number $k$ in @thm-linear-map-basis and @fig-linmap-basis has a special name:

#defn[Rank][
  Let $T : V -> W$ be a linear map between finite-dimensional vector spaces.
  The *rank* of $T$ is defined as
  $ rank(T) := dim im T. $
]

#tip[
  Remember how the dimension of a vector space is its most important number?
  Rank plays a similar role:
  *the rank is the most important number associated to a linear map*.
]

Using this term, we could rephrase the conclusion $dim ker T = n-k$ in @thm-linear-map-basis
as the following corollary:
#cor[Rank-nullity theorem][
  Let $V$ and $W$ be finite-dimensional vector spaces.
  If $T : V -> W$, then
  $ dim V = dim ker T + rank(T). $
] <thm-rank-nullity>
(Some other textbooks use the word _nullity_ to refer to $dim ker T$, but we won't do so.)

#todo[examples]

== Full rank

From @thm-linear-map-basis, we know $ rank(T) <= min(dim V, dim W). $
We use the words "full rank" to mean "largest possible rank under @thm-linear-map-basis", that is:
#defn[Full rank][
  Let $T : V -> W$ be a linear map between finite-dimensional vector spaces.
  We say $T$ has *full rank* if $ rank(T) = min(dim V, dim W). $
]

There are special words for particular cases of "full rank".
However, they may not be obviously related at first:

#defn[Injectivity and surjectivity][
  Let $T : V -> W$ be a linear map.

  - We say $T$ is *injective* if,
    for every $bf(w) in W$, there is _at least_ one $bf(v)$ such that $T(bf(v)) = bf(w)$.
  - We say $T$ is *surjective* if,
    for every $bf(w) in W$, there is _at most_ one $bf(v)$ such that $T(bf(v)) = bf(w)$.
  - We say $T$ is *bijective* or an *isomorphism* if,
    for every $bf(w) in W$, there is _exactly_ one $bf(v)$ such that $T(bf(v)) = bf(w)$.
    In this case, we also write $V tilde.equiv W$.
]

#exer[
  Show that $T$ is injective if and only if $ker T = {bf(0)}$.
] <exer-inj-iff-no-kernel>

Depending on your prior education, you may recognize the words
"injective", "surjective", "bijective" from many other contexts.
They aren't specific to linear algebra; you can use these words for any sort of function.
Also, the words _one-to-one_ and _onto_ are older synonyms for "injective" and "surjective",
but we won't use these words because they are too easy to confuse with each other.

What does this have to do with rank? Because of this:

#thm[Injectivity and surjectivity are special cases of full rank][
  Let $T : V -> W$ be a linear map, with $V$ and $W$ finite-dimensional.
  Then:

  1. $T$ is injective if and only if $rank(T) = dim V$.
  2. $T$ is surjective if and only if $rank(T) = dim W$.
  3. $T$ is an isomorphism if and only if $rank(T) = dim V = dim W$.
] <thm-inj-surj-full-rank>

#proof[
  The first item is just @exer-inj-iff-no-kernel restated.
  The second item is by definition.
  The third item follows by putting the other two together.
]

#todo[examples]

== Example: Lagrange interpolation

In a lot of situations, you might already _know_ that $dim V = dim W$
In that case, @thm-inj-surj-full-rank plays a similar role to
@propn-50-off-basis as a "50% off" result:
if you want $T$ to be an isomorphism, you only need _one_ of injective or surjective.

Here's an example application of this situation that might look at first
like it comes out of your high school algebra class,
since it doesn't reference linear algebra at all.
Don't worry, it's related.

#thm[Lagrange interpolation][
  Suppose $(x_1, y_1)$, $(x_2, y_2)$, ..., $(x_(n+1), y_(n+1))$ are $n$ points
  with different $x$-coordinates.
  Then there exists a unique polynomial $P in PP_n$
  such that $P(x_i) = y_i$ for all $i$.
]
When $n = 1$ for example, this loosely
says there is a unique line joining two points.

#todo[draw an illustration for $n = 2$]

#proof[
  Consider the linear map
  $ T : PP_n -> RR^(n+1) " defined by " P |-> vec(P(x_1), P(x_2), dots.v, P(x_(n+1))). $
  This is indeed a linear map because,
  well, $T(P + Q) = T(P) + T(Q)$ and $T(c P) = c T(P)$.
  The problem is to show that $T$ is an isomorphism

  Since $dim PP_n = n+1 = dim RR^(n+1)$, by @thm-inj-surj-full-rank,
  we only need to prove $T$ is injective to obtain that it is bijective.
  Equivalently, we need to show that $dim ker T = 0$.

  But suppose $P in ker T$, meaning $P(x_1) = dots.c = P(x_(n+1)) = 0$.
  Then $P$ has roots at $n+1$ different inputs, yet $deg P <= n$.
  So $P$ must be exactly the zero polynomial, as desired.
]

== Exercises

#todo[these exercises are probably still too abstract right now and should be concretized a bit]
#todo[eigen exercise here might be good]

#exer[
  Let $V$ and $W$ be finite-dimensional vector spaces, with $n = dim V$ and $m = dim W$.
  Show that the set of all linear maps from $V$ to $W$ is itself a vector space,
  and calculate its dimension in terms of $m$ and $n$.
]

#exer[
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
] <exer-injective-table>

#exerstar[TSTST 2014][
  Let $P(x)$ and $Q(x)$ be arbitrary polynomials with real coefficients,
  and let $d$ be the degree of $P(x)$.
  Assume that $P(x)$ is not the zero polynomial.
  Prove that there exist polynomials $A(x)$ and $B(x)$ such that

  1. Both $A$ and $B$ have degree at most $d/2$,
  2. At most one of $A$ and $B$ is the zero polynomial,
  3. $P$ divides $A + Q dot B$.
]

#exer[
  Let $V$ be a finite-dimensional vector space.
  Let $T : V -> V$ be a linear map which is idempotent,
  meaning $T(T(bf(v))) = T(bf(v))$ for each $bf(v) in V$.
  Prove that $ V = ker T plus.o im T. $
]
