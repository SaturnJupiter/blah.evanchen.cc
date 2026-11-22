#import "@local/evan:1.0.0":*
#let Lam = $inline(scripts(and.big))$

= Wedge products <ch-wedge>

To give you further practice with vector spaces that aren't $RR^n$ or thin variations thereof,
we'll define a new vector space in this chapter called $Lam^k V$.
The wedge product will really shine in @ch-dets,
when we use them to give a better definition of determinant than you learned in school.

== Defining $Lam^2 V$

#defn[$Lam^2 V$][
  We introduce a new symbol $bf(v) and bf(w)$
  which is called the *2-wedge product* of $bf(v)$ and $bf(w)$.
  Again following wishlist philosophy, we'll say what rules it obeys.

  / Distributive axiom:
      As you would expect for something with the name product,
      we agree that $(bf(v)_1 + bf(v)_2) and bf(w) = bf(v)_1 and bf(w) + bf(v)_2 and bf(w)$,
      and similarly for distributing on the right.

  / Scaling axiom:
    We allow *scaling by constants in either component*, meaning
    $(c dot bf(v)) and bf(w) = bf(v) and (c dot bf(w)) = c(bf(v) and bf(w))$.
    This way, the 2-wedges can be considered as a real vector space.

  / Anticommutative axiom:
    We decree that
    $ bf(v) and bf(w) = - bf(w) and bf(v). $
    In particular, by taking $bf(v) = bf(w)$ in the anticommutative axiom,
    it follows that $ bf(v) and bf(v) = 0. $

  Addition is commutative.
  These are the only allowed transformations:
  two expressions are equal if I can get from one to the other like this.
  The space of sums of 2-wedges is denoted $Lam^2 V$.
]
(It is customary to just write $0$ for the zero vector of $Lam^2 V$,
rather than an abomination like $bf(0) and bf(0)$.)

This will make a lot more sense if I show an example calculation.
#example(title: [Example:
    Simplifying $(bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_2)$ in $Lam^2 RR^2$])[
  Let $V = RR^2$.
  Let's see how we can simplify
  $ (bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_2) in Lam^2 V $
  by appealing to our axioms.
  If you learned the "FOIL" axiom in grade school, that will give you the right instinct:
  $ (bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_2)
    &= bf(e)_1 and (3 bf(e)_1) + (2 bf(e)_2) and (3 bf(e)_1)
      + bf(e)_1 and (4 bf(e)_2) + (2 bf(e)_2) and (4 bf(e)_2) \
    &= 3 (bf(e)_1 and bf(e)_1) + 6 (bf(e)_2 and bf(e)_1)
      + 4 (bf(e)_1 and bf(e)_2) + 8 (bf(e)_2 and bf(e)_2) \
    &= 3 dot 0 - 6 bf(e)_1 and bf(e)_2 + 4 bf(e)_1 and bf(e)_2 + 8 dot 0 \
    &= -2 bf(e)_1 and bf(e)_2. $
  (You could also write $2 bf(e)_2 and bf(e)_1$ if you prefer, it makes no difference.
  To choose an arbitrary convention, let's just agree to put the smaller subscript first.)
]

#example(title: [Example: Simplifying
    $(bf(e)_1 + 2 bf(e)_2 + 3 bf(e)_3) and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3)$ in $Lam^2 RR^3$.])[
  Let $V = RR^3$.
  We can expand
  $ &#hide[=] (bf(e)_1 + 2 bf(e)_2 + 3 bf(e)_3) and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3) \
    &= bf(e)_1 and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3)
      + 2 bf(e)_2  and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3)
      + 3 bf(e)_3 and (4 bf(e)_1 + 5 bf(e)_2 + 6 bf(e)_3) \
    &= (5 bf(e)_1 and bf(e)_2 + 6 bf(e)_1 and bf(e)_3)
      + (8 bf(e)_2 and bf(e)_1 + 12 bf(e)_2 and bf(e)_3)
      + (12 bf(e)_3 and bf(e)_1 + 15 bf(e)_3 and bf(e)_2) \
    &= (5 - 8)(bf(e_1) and bf(e)_2) + (6 - 12)(bf(e_1) and bf(e)_3) + (12 - 15)(bf(e_2) and bf(e)_3) \
    &= -3 bf(e_1) and bf(e)_2 - 6 bf(e_1) and bf(e)_3 - 3 bf(e_2) and bf(e)_3.  $
]

You can try one yourself now:

#exer[
  In $Lam^2 RR^3$, show that
  $ (bf(e)_1 + 2 bf(e)_2) and (3 bf(e)_1 + 4 bf(e)_2 + 5 bf(e)_3)
    = - 2 bf(e)_1 and bf(e)_2 + 5 bf(e)_1 and bf(e)_3 + 10 bf(e)_2 and bf(e)_3. $
]

#remark(title: [Anticommutativity actually follows from $bf(v) and bf(v) = 0$])[
  Actually, if you read a normal textbook, instead of the anticommutative axiom,
  they use $ bf(v) and bf(v) = 0 $ as the given instead.
  The reason this is enough is because you can _deduce_ the anticommutative axiom
  from three applications of this rule:
  $ 0 &= (bf(v) + bf(w)) and (bf(v) + bf(w)) \
      &= bf(v) and bf(v) + bf(v) and bf(w) + bf(w) and bf(v) + bf(w) and bf(w) \
      &= 0 + bf(v) and bf(w) + bf(w) and bf(v) + 0 $
  and so the anticommutative axiom follows.
]

== $Lam^2 V$ is $binom(n,2)$-dimensional with the expected basis

After getting your hands dirty with arithmetic in $Lam^2 RR^2$ and $Lam^2 RR^3$,
you can probably tell that:

- $Lam^2 RR^2$ seems to be one-dimensional, with basis $bf(e)_1 and bf(e)_2$
- $Lam^2 RR^3$ seems to be two-dimensional, with basis
  $bf(e)_1 and bf(e)_2$, $bf(e)_1 and bf(e)_3$, and $bf(e)_2 and bf(e)_3$.

Suppose we're now working in $Lam^2 RR^5$, and with a standard basis $bf(e)_1$ through $bf(e)_5$.
If you see where this is going, you might be able to tell this should be $10$-dimensional,
with basis given by
$ & bf(e)_1 and bf(e)_2, #h(2em) bf(e)_1 and bf(e)_3, #h(2em) bf(e)_1 and bf(e)_4, #h(2em) bf(e)_1 and bf(e)_5, \
  & bf(e)_2 and bf(e)_3, #h(2em) bf(e)_2 and bf(e)_4, #h(2em) bf(e)_2 and bf(e)_5, \
  & bf(e)_3 and bf(e)_4, #h(2em) bf(e)_3 and bf(e)_5, \
  & bf(e)_4 and bf(e)_5. $
There is a notation from combinatorics for this sort of counting:
we write $binom(5,2) = 10$,
because there are $10$ ways to pick two different numbers from ${1,2,3,4,5}$,
without regard to order.
More generally,

#defn[
  The notation $binom(n,k)$ denotes the number of ways to pick $k$ numbers from ${1,...,n}$.
]

(The name for this notation is "binomial coefficient".)
With this in place, we can now write the theorem you are expecting to see:

#thm[
  Let $V$ be an $n$-dimensional vector space,
  and choose any basis $bf(v)_1$, ..., $bf(v)_n$.
  Then the $binom(n,2)$ wedges of the form $ bf(v)_i and bf(v)_j, $ where $i < j$,
  form a basis of $Lam^2 V$.
  In particular, $ dim Lam^2 V = binom(n, 2). $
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
  because our definition of equality in $Lam^2 V$ is based on
  "can I get from one to another using the wedge product axioms?".

  To be concrete, consider even the expression $bf(e)_1 and bf(e)_2$ in $RR^2$.
  It's actually not even obvious that this is nonzero.
  The statement "$bf(e)_1 and bf(e)_2 != 0$" is actually saying that
  "there is no sequence of operations we can do, using the wedge product axioms,
  no matter how hard we try,
  that would somehow transform $bf(e)_1 and bf(e)_2$ into $0$".
]

== The wedge product $bf(v) and bf(w)$ interprets the area of a parallelogram formed by $bf(v)$ and $bf(w)$

- explain first two axioms
- explain why signed areas matter (draw an example of plus going the "other" way)

== Defining $Lam^k V$

#thm[
  $Lam^k V$ is $binom(n,k)$-dimensional
] <thm-wedge-basis>

== $star.filled$ Cross products are a poor man's wedge product

You should only read this section if you already know what a "cross product" is.
In that case, we'll show the cross product is a thinly disguised version of $Lam^2 RR^3$.

#todo[three dragons meme: "$bf(v) dot bf(w)$", "$bf(v) and bf(w)$", "$bf(v) times bf(w)$"]

== Exercises
