#import "@local/evan:1.0.0":*
#let Lam = $inline(scripts(and.big))$

= Wedge products <ch-wedge>

#todo[this chapter needs to be written]

== Defining $Lam^2(V)$

#definition(title: [Definition: $Lam^2(V)$])[
  We introduce a new symbol $bf(v) and bf(w)$
  which is called the *2-wedge product* of $bf(v)$ and $bf(w)$.
  Again following wishlist philosophy, we'll say what rules it obeys.

  / Distributive axiom:
      As you would expect for something with the name product,
      we agree that $(bf(v)_1 + bf(v)_2) and bf(w) = bf(v)_1 and bf(w) + bf(v)_2 and bf(w)$
      (and similarly for distributing on the right).

  / Scaling axiom:
    We allow *scaling by constants in either component*, meaning
    $(c dot bf(v)) and bf(w) = bf(v) and (c dot bf(w)) = c(bf(v) and bf(w))$.
    This way, the 2-wedges can be considered as a real vector space.

  / Anticommutative axiom:
    We decree that
    $ bf(v) and bf(w) = - bf(w) and bf(v). $

  In particular, by taking $bf(v) = bf(w)$ in the anticommutative axiom,
  it follows that $ bf(v) and bf(v) = 0. $
  The space of sums of 2-wedges is denoted $Lam^2(V)$.
]
These are the only allowed transformations:
two expressions are equal if I can get from one to the other like this.
There's no further simplification.

This will make a lot more sense if I show an example calculation.
#example(title: [Example: Simplifying $(bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_3)$])[
  Let $V = RR^2$.
  Let's see how we can simplify
  $ (bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_3) in Lam^2 (V) $
  by appealing to our axioms.
  #todo[write this]
]

#example(title: [Example: Simplifying $(bf(e)_1 + 2 bf(e)_2 + 3 bf(e)_3) and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_2)$])[
  Let $V = RR^3$.
  #todo[write this]
]

#exer[do some examples]

== $Lam^2(V)$ is $binom(n,2)$-dimensional with the expected basis

#todo[write out five vectors as an example]

#thm[
  Let $V$ be an $n$-dimensional vector space,
  and choose any basis $bf(v)_1$, ..., $bf(v)_n$.
  Then the $binom(n,2)$ wedges of the form $bf(v)_i and bf(v)_j$, where $i < j$,
  form a basis of $Lam^2(V)$.
] <thm-2-wedge-basis>

We will not prove this theorem here, as this is actually the most difficult theorem
(by a long shot) in all of Phase I.
In fact, we will not be able to prove it until Phase V,
at which point we do so in the starred section #todo[link].

#digression(title: [Digression: What is there to even prove in @thm-2-wedge-basis?])[
  The difficulty of @thm-2-wedge-basis might be surprising to you
  because it seems like it should be obvious that it's true from the examples.
  What's missing from the proof?

  It's indeed clear that $bf(v)_i and bf(v)_j$ are _spanning_,
  because we can expand using the axioms as we have done so.
  The problem is linear independence,
  because our definition of equality in $Lam^2(V)$ is based on
  "can I get from one to another using the wedge product axioms?".

  To be concrete, consider even the expression $bf(e)_1 and bf(e)_2$ in $RR^2$.
  It's actually not even obvious that this is nonzero.
  The statement "$bf(e)_1 and bf(e)_2 != bf(0)$" is actually saying that
  "there is no sequence of operations we can do, using the wedge product axioms,
  no matter how hard we try,
  that would somehow transform $bf(e)_1 and bf(e)_2$ into $bf(0)$".
]

== The wedge product $bf(v) and bf(w)$ interprets the area of a parallelogram formed by $bf(v)$ and $bf(w)$

- explain first two axioms
- explain why signed areas matter (draw an example of plus going the "other" way)

== Defining $Lam^k (V)$

== $star.filled$ Cross products are a poor man's wedge product

You should only read this section if you already know what a "cross product" is.
In that case, we'll show the cross product is a thinly disguised version of $Lam^2(RR^3)$.

#todo[three dragons meme: "$bf(v) dot bf(w)$", "$bf(v) and bf(w)$", "$bf(v) times bf(w)$"]

== Exercises
