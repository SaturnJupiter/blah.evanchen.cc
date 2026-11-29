#import "@local/evan:1.0.0":*
#let Lam = $inline(scripts(and.big))$

= Endomorphisms and determinants <ch-dets>

There is a special word for a linear map from a space to itself:
#defn[
  An *endomorphism* is a linear map $T : V -> V$.
]
In this chapter we will only talk about endomorphisms.
Like with dimension and rank, the concept of determinant is critical:
#tip[
  *The determinant is the most important number associated to an endomorphism*.
  In particular, whether the determinant is zero or not will tell you a lot of information.
]

Normally, defining the determinant is quite difficult.
However, with @ch-wedge completed, we'll be able to do so pretty quickly.

== The map $Lam^k T : Lam^k V -> Lam^k V$

Let's tie our newfound knowledge of linear maps into wedge products.
If you have an endomorphism $T : V -> V$,
then you can extend it to an endomorphism on the $k$-wedge product (for any $k$) like so:
#defn[
  Let $T : V -> V$ be an endomorphism, and $k >= 1$ an integer.
  Then we define a map $Lam^k T : Lam^k V -> Lam^k V$ by
  $ bf(v)_1 and bf(v)_2 and dots.c and bf(v)_m
    |-> T(bf(v)_1) and T(bf(v)_2) and dots.c and T(bf(v)_m) $
]
It is not difficult to check, using the axioms, that this is indeed a well-defined linear map.

#example(title: [Example of $Lam^2 T$ for $T : RR^4 -> RR^4$])[
  Let $T : RR^4 -> RR^4$ be the endomorphism defined by
  let $T(bf(e)_1) = bf(e)_2$, $T(bf(e)_2) = 2 bf(e)_3$, $T(bf(e)_3) = bf(e)_3$ and $T(bf(e)_4) = 2 bf(e)_2 + bf(e)_3$.
  Then, for example, $Lam^2 T$ would send
  $
    (bf(e)_1 and bf(e)_2) + (bf(e)_3 and bf(e)_4)
    &|-> T(bf(e)_1) and T(bf(e)_2) + T(bf(e)_3) and T(bf(e)_4) \
    &= bf(e)_2 and 2 bf(e)_3 + bf(e)_3 and (2 bf(e)_2 + bf(e)_3) \
    &= 2(bf(e)_2 and bf(e)_3 + bf(e)_3 and bf(e)_2) \
    &= 0.
  $
]

Now here's something interesting.
Suppose $V$ is finite-dimensional, with $n = dim V$.
Then $Lam^n V$ should be a space of dimension $binom(n, n) = 1$,
i.e. it's a one-dimensional space.
But we know that _a linear map from $RR$ to $RR$ is just multiplication by a constant_.
Hence $and.big^n(T)$ is multiplication by some constant.
#defn[Determinant][
  Let $T : V -> V$, where $n = dim V$.
  Then $Lam^n T$ is multiplication by a constant $c$;
  we define the *determinant* of $T$, denoted $det T$, as that constant.
]
And that is the definition of a determinant!

#example(title: [The determinant of a $2 times 2$ matrix])[
  For $V = RR^2$ with standard basis $bf(e)_1$ and $bf(e)_2$, let
  $ T = mat(a, c; b, d). $
  In other words, $T(bf(e)_1) = a bf(e)_1 + b bf(e)_2$ and $T(bf(e)_2) = c bf(e)_1 + d bf(e)_2$.

  Consider $Lam^2 V$, which is one-dimensional with basis $bf(e)_1 and bf(e)_2$.
  Now $Lam^2 T$ sends it to
  $
    bf(e)_1 and bf(e)_2 stretch(|->)^(Lam^2 T) T(bf(e)_1) and T(bf(e)_2)
    = (a bf(e)_1 + b bf(e)_2) and (c bf(e)_1 + d bf(e)_2)
    = (a d - b c)(bf(e)_1 and bf(e)_2).
  $
  So $Lam^2 T : Lam^2 V -> Lam^2 V$ is multiplication by $a d - b c$,
  because it sent $bf(e)_1 and bf(e)_2$ to $(a d - b c)(bf(e)_1 and bf(e)_2)$.
  Hence, we say $det T = a d - b c$.
]

#todo[3D determinant]

The beauty of this definition is that the definition doesn't refer to the choice of basis of $V$.
This means when actually calculating it, you can use any basis you like,
and it'll always get the same answer.

== The determinant is multiplicative

== The determinant detects isomorphism

== The impractical Leibniz formula for the determinant

#todo[impracticality of the Leibniz formula]

== Practical determinants using row and column operations

== $star.filled$ Example: Norms and Pell equations <sec-norms>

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

#exerstar[Cauchy-Binet formula][
  Let $n >= s >= 1$ be integers,
  and let $A$ and $B$ be an $s times n$ matrix and $n times s$ matrix, respectively.
  (Hence $A B$ is an $s times s$ matrix.)
  For any subset $S subset.eq {1, 2, ..., n}$ with $|S| = s$,
  we let $A_S$ be the $s times s$ submatrix of $A$ of the rows with indices in $S$
  and let $B_S$ be the $s times s$ submatrix of $B$ of the columns with indices in $S$.
  Prove that
  $ det(A B) = sum_(|S| = s) det A_S det B_S. $
]
