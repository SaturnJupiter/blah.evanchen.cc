#import "@local/evan:1.0.0":*

= Determinants <ch-dets>

#danger[
  *THIS CHAPTER HAS NOT BEEN WRITTEN YET.*
  For now, this is just a dump of loosely corresponding content from Napkin/LAMV.
]

The goal of this chapter is to give the basis-free
definition of the determinant:
that is, we're going to define $det T$
for $T : V -> V$ without making reference to the encoding for $T$.
This will make it obvious that the determinant of a matrix
does not depend on the choice of basis,
and that several properties are vacuously true
(e.g. that the determinant is multiplicative).

The determinant is only defined for finite-dimensional
vector spaces, so if you want you can restrict
your attention to finite-dimensional vector spaces for this chapter.

== Wedge product


Just like $ee_1 and ee_2$ was a basis earlier, we can find the basis
for general $m$ and $n$.
#propn[Basis of the wedge product][
  Let $V$ be a vector space with basis $bf(v)_1$, ..., $bf(v)_n$.
  A basis for $and.big^m(V)$ consists of the elements
  $ bf(v)_(i_1) and bf(v)_(i_2) and dots.c and bf(v)_(i_m) $
  where
  $ 1 <= i_1 < i_2 < dots.c < i_m <= n. $
  Hence $and.big^m(V)$ has dimension $binom(n, m)$.
] <propn-wedge-basis>
#proof[Sketch of proof][
  #todo[Napkin's sketch goes through the basis of the tensor product.]
  Here we have the property that (a)
  if two basis elements re-appear then the whole thing becomes zero,
  thus we should assume the $i$'s are all distinct;
  and (b) we can shuffle around elements,
  and so we arbitrarily decide to put the basis elements
  in increasing order.
]

== The determinant

Now we're ready to define the determinant.
Suppose $T : V -> V$ is a square matrix.
We claim that the map $and.big^m(V) -> and.big^m(V)$ given on wedges by
$ bf(v)_1 and bf(v)_2 and dots.c and bf(v)_m
  |-> T(bf(v)_1) and T(bf(v)_2) and dots.c and T(bf(v)_m) $
and extending linearly to all of $and.big^m(V)$ is a
well-defined linear map.
(Here "well-defined" means that equivalent elements of the domain
get mapped to equivalent elements of the codomain.
This, and linearity, both follow from $T$ being a linear map.)
We call that map $and.big^m(T)$.
#example(title: [Example of $and.big^m(T)$])[
  In $V = RR^4$ with standard basis $ee_1$, $ee_2$, $ee_3$, $ee_4$,
  let $T(ee_1) = ee_2$, $T(ee_2) = 2 ee_3$, $T(ee_3) = ee_3$ and $T(ee_4) = 2 ee_2 + ee_3$.
  Then, for example, $and.big^2(T)$ sends
  $
    (ee_1 and ee_2) + (ee_3 and ee_4)
    &|-> T(ee_1) and T(ee_2) + T(ee_3) and T(ee_4) \
    &= ee_2 and 2 ee_3 + ee_3 and (2 ee_2 + ee_3) \
    &= 2(ee_2 and ee_3 + ee_3 and ee_2) \
    &= bf(0).
  $
]

Now here's something interesting.
Suppose $V$ has dimension $n$, and let $m = n$.
Then $and.big^n(V)$ has dimension $binom(n, n) = 1$ --- it's a one dimensional space!
Hence $and.big^n(V) tilde.equiv RR$.

So $and.big^n(T)$ can be thought of as a linear map from $RR$ to $RR$.
But we know that _a linear map from $RR$ to $RR$ is just multiplication by a constant_.
Hence $and.big^n(T)$ is multiplication by some constant.
#defn[Determinant][
  Let $T : V -> V$, where $V$ is an $n$-dimensional vector space.
  Then $and.big^n(T)$ is multiplication by a constant $c$;
  we define the *determinant* of $T$ as $c = det T$.
]

#example(title: [The determinant of a $2 times 2$ matrix])[
  Let $V = RR^2$ again with basis $ee_1$ and $ee_2$.
  Let
  $ T = mat(a, c; b, d). $
  In other words, $T(ee_1) = a ee_1 + b ee_2$
  and $T(ee_2) = c ee_1 + d ee_2$.

  Now let's consider $and.big^2(V)$.
  It has a basis $ee_1 and ee_2$.
  Now $and.big^2(T)$ sends it to
  $
    ee_1 and ee_2 stretch(|->)^(and.big^2(T))
    T(ee_1) and T(ee_2) =
    (a ee_1 + b ee_2) and (c ee_1 + d ee_2)
    = (a d - b c)(ee_1 and ee_2).
  $
  So $and.big^2(T) : and.big^2(V) -> and.big^2(V)$
  is multiplication by $det T = a d - b c$,
  because it sent $ee_1 and ee_2$ to
  $(a d - b c)(ee_1 and ee_2)$.
]
And that is the definition of a determinant.
Once again, since we defined it in terms of $and.big^n(T)$,
this definition is totally independent of the choice of basis.
In other words, the determinant can be defined based on $T : V -> V$ alone
without any reference to matrices.

#exer[
  Why does $and.big^n(S compose T) = and.big^n(S) compose and.big^n(T)$?
]
In this way, we also get $ det(S compose T) = det(S) det(T) $ for free.

More generally if we replace $2$ by $n$,
and write out the result of expanding
$ (a_(11) ee_1 + a_(21) ee_2 + dots.c) and dots.c and
  (a_(1 n) ee_1 + a_(2 n) ee_2 + dots.c + a_(n n) ee_n) $
then you will get the formula
$ det(A) = sum_(sigma in S_n) op("sgn")(sigma)
  a_(1, sigma(1)) a_(2, sigma(2)) dots.c a_(n, sigma(n)) $
called the *Leibniz formula* for determinants.
American high school students will recognize it;
this is (unfortunately) taught as the definition of the determinant,
rather than a corollary of the better definition using wedge products.

#todo[Define $S_n$ and $op("sgn")$ before the Leibniz formula.]

#exer[
  Verify that expanding the wedge product
  yields the Leibniz formula for $n = 3$.
]

== Exercises

#exer[
  Let $M$ be an $n times n$ matrix whose entries are all digits in ${0,1,...,9}$.
  Suppose each of the $n$ rows, when read as an $n$-digit decimal number,
  gives a multiple of $d$, for some positive integer $d$.
  Show that $det M$ is a multiple of $d$.

  (For example, if $d=163$, then one choice of $M$ might be $M = mat(3,2,6;4,8,9;8,1,5)$,
  since $326$, $489$, and $815$ are all multiples of $d$.
  Indeed, $det M = -163$.)
]

#prob[Column operations][
  Show that for any real numbers $x_(i j)$ (here $1 <= i, j <= n$) we have
  $
    det mat(
      x_(11), x_(12), dots.c, x_(1 n);
      x_(21), x_(22), dots.c, x_(2 n);
      dots.v, dots.v, dots.down, dots.v;
      x_(n 1), x_(n 2), dots.c, x_(n n)
    )
    =
    det mat(
      x_(11) + c x_(12), x_(12), dots.c, x_(1 n);
      x_(21) + c x_(22), x_(22), dots.c, x_(2 n);
      dots.v, dots.v, dots.down, dots.v;
      x_(n 1) + c x_(n 2), x_(n 2), dots.c, x_(n n)
    ).
  $
]

#prob[Extension to @prob-equal-dimension][
  Let $T : V -> V$ be a map of finite-dimensional vector spaces.
  Prove that $T$ is an isomorphism
  if and only if $det T != 0$.
]

#prob[Based on Sweden 2010][
  A herd of $1000$ cows of nonzero weight is given.
  Prove that we can remove one cow such that the remaining $999$ cows
  cannot be partitioned into two sets with equal sum of weights.
]

#prob[Cauchy-Binet formula][
  Let $n >= s >= 1$ be integers,
  and let $A$ and $B$ be an $s times n$ matrix and $n times s$ matrix, respectively.
  (Hence $A B$ is an $s times s$ matrix.)
  For any subset $S subset.eq {1, 2, ..., n}$ with $|S| = s$,
  we let $A_S$ be the $s times s$ submatrix of $A$ of the rows with indices in $S$
  and let $B_S$ be the $s times s$ submatrix of $B$ of the columns with indices in $S$.
  Prove that
  $ det(A B) = sum_(|S| = s) det A_S det B_S. $
]
