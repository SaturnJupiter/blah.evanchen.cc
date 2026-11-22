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
- $Lam^2 RR^3$ seems to be three-dimensional, with basis
  $bf(e)_1 and bf(e)_2$, $bf(e)_1 and bf(e)_3$, and $bf(e)_2 and bf(e)_3$.

Suppose we're now working in $Lam^2 RR^5$, and with a standard basis $bf(e)_1$ through $bf(e)_5$.
If you see where this is going, you might be able to tell this should be $10$-dimensional,
with basis given by
$ bf(e)_1 and bf(e)_2, #h(2em) bf(e)_1 and bf(e)_3, #h(2em) bf(e)_1 and bf(e)_4, #h(2em) bf(e)_1 and bf(e)_5,& \
  bf(e)_2 and bf(e)_3, #h(2em) bf(e)_2 and bf(e)_4, #h(2em) bf(e)_2 and bf(e)_5,& \
  bf(e)_3 and bf(e)_4, #h(2em) bf(e)_3 and bf(e)_5,& \
  bf(e)_4 and bf(e)_5.& $
There is a notation from combinatorics for this sort of counting:
we write $binom(5,2) = 10$,
because there are $10$ ways to pick two different numbers from ${1,2,3,4,5}$,
without regard to order.
More generally,

#defn[
  The notation $binom(n,k)$ denotes the number of ways to pick $k$ numbers from ${1,...,n}$.
]

The name for this notation is "binomial coefficient".
Here's some optional counting practice if you want it:

#exerstar[
  Show that $binom(n,2) = 1/2 n (n-1)$.
]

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
In fact, we will not be able to prove it until Phase V;
the proof is recorded in @ch-pfwedge.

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

Let $V = RR^2$, and let $bf(v) = a bf(e)_1 + b bf(e)_2$, $bf(w) = c bf(e)_1 + d bf(e)_2$.
We can simplify $bf(v) and bf(w)$ in $and.big^2(V)$.
$
  bf(v) and bf(w) &= (a bf(e)_1 + b bf(e)_2) and (c bf(e)_1 + d bf(e)_2) \
  &= a c (bf(e)_1 and bf(e)_1) + b d (bf(e)_2 and bf(e)_2)
    + a d (bf(e)_1 and bf(e)_2) + b c (bf(e)_2 and bf(e)_1) \
  &= a d (bf(e)_1 and bf(e)_2) + b c (bf(e)_2 and bf(e)_1) \
  &= (a d - b c) (bf(e)_1 and bf(e)_2).
$

So what is $a d - b c$; how do we interpret it?
You might already recognize it:

- You might know that the area of the parallelogram
  formed by $bf(v)$ and $bf(w)$ is $a d - b c$.
- You might recognize it as the determinant of $mat(a, c; b, d)$.
  In fact, you might even know that the determinant
  is meant to interpret hypervolumes.

#figure(
  image("/figures/wedge-area.svg", width: auto),
  caption: [The wedge $bf(v) and bf(w)$ measures the signed area of a parallelogram.],
) <fig-wedge-area>

Here's what I will try to convince you this section:
#idea[
  The wedge product $bf(v) and bf(w)$ is meant to interpret
  the signed area of the parallelogram formed by $bf(v)$ and $bf(w)$.
  More precisely, the equation
  $ bf(v) and bf(w) = (a d - b c) (bf(e)_1 and bf(e)_2) $
  should be interpreted as saying the signed area of the parallelogram made by $bf(v)$ and $bf(w)$
  is $a d - b c$ times that of the unit square $bf(e)_1 and bf(e)_2$.
]
Here, by "signed" area, we have to adopt a convention.
We'll agree that when reading $bf(v) and bf(w)$,

- The area is considered positive if going from $bf(v)$ to $bf(w)$ goes counterclockwise;
- The area is considered negative if going from $bf(w)$ to $bf(v)$ goes clockwise.

So $bf(e)_1 and bf(e)_2$ really is the unit square with area considered as $+1$.

Now, how can I convince you?
What I propose is to *explain how each axiom in our wedge product
corresponds to a _property_ of area you already believe*.
If you agree with each of those,
then it follows that whatever number appears in front of $bf(e)_1 and bf(e)_2$
has to correspond to what you think of as the area of the parallelogram.#footnote[
  I say "what you think of" intentionally.
  The catch is that you probably never learned a formal definition of "area" in school geometry,
  even though you intuitively know how areas should behave.
  This is for good reason: defining area formally is actually quite technical.
  (What does it really mean to say a unit circle has area $pi$ but a unit square has area $1$?
  If you really want to know, check out "Formal Definition" under the
  #link("https://en.wikipedia.org/wiki/Area#Formal_definition")[Wikipedia article for "Area"].
  But this is a undergraduate linear algebra class
  and I don't want to turn it into measure theory class.)
]

=== Distributive axiom: corresponds to parallelogram addition

In @fig-wedge-distrib1 we illustrate what the distributivity axiom
$ bf(v)_1 and bf(w) + bf(v)_2 and bf(w) = (bf(v)_1 + bf(v)_2) and bf(w) $
is saying:
the two shaded areas in the left figure sum to the one on the right.
You can verify this is true in a couple ways.
If you think the area of a parallelogram as base times height,
then using the $bf(w)$ as a base proves it.
Alternatively, you can cut the little triangle in the bottom
(formed by $bf(0)$, $bf(v)_1$ and $bf(v)_1+bf(v)_2$) and slide it upwards.

You can verify this is true in a couple ways.
If you think the area of a parallelogram as base times height,
then using the $bf(w)$ as a base proves it.
Alternatively, you can cut the little triangle in the bottom
(formed by $bf(0)$, $bf(v)_1$ and $bf(v)_1+bf(v)_2$) and slide it upwards.

#figure(
  image("/figures/wedge-distrib1.svg", width: auto),
  caption: [The blue regions and the green one have the same area.],
) <fig-wedge-distrib1>

Truthfully, we probably want to think a bit about cases because of the signed areas.
For example, @fig-wedge-distrib2 shows another way to draw the picture.
Here, in the left half, the light blue area is considered positive,
and the dark blue area is considered negative.
(In contrast, @fig-wedge-distrib1 was chosen to have all positive areas.)
So they still sum up to the (positive) green area on the right, and we're okay.

#figure(
  image("/figures/wedge-distrib2.svg", width: auto),
  caption: [The blue regions on the left still sum to the green one,
    so long as we are accounting for _signed_ areas.],
) <fig-wedge-distrib2>

=== Scaling axiom: corresponds to scaling the side of length

The axiom
$ (c dot bf(v)) and bf(w) = bf(v) and (c dot bf(w)) = c(bf(v) and bf(w)) $
is saying that if I scale either side of a parallelogram by a factor of $c$,
then the area scales by a factor of $c$ as well.
This is clearly true.

=== Anticommutative axiom: corresponds to sign convention

The anticommutativity $bf(v) and bf(w) = - bf(w) and bf(v)$
follows by noting that in our signed area convention,
switching the two vectors goes from counterclockwise to clockwise or vice-versa.

Alternatively, as we mentioned earlier in the chapter,
anticommutativity also follows from just $bf(v) and bf(v) = 0$,
which is the same as saying a degenerate parallelogram has no area.
This may be more convincing to you if you don't like anticommutativity.

== $star.filled$ Cross products are a poor man's $Lam^2 RR^3$

You should only read this section if you already know what a "cross product" is.
In that case, we'll show the cross product is a thinly disguised version of $Lam^2 RR^3$.

#todo[three dragons meme: "$bf(v) dot bf(w)$", "$bf(v) and bf(w)$", "$bf(v) times bf(w)$"]

== Defining $Lam^k V$

There's actually nothing special about $Lam^2 V$.
We can just as easily define $Lam^k V$.

#defn[Wedge product $Lam^k (V)$][
  Let $V$ be a vector space and $k$ a positive integer.
  The space $Lam^k (V)$ is defined by symbols of the form
  $ bf(v)_1 and bf(v)_2 and ... and bf(v)_k $
  subject to the following axioms:

  / Distributive axiom: As before, it's fully distributive.

  / Scaling axiom: As before, scaling in any vector is fine:
    $ c dot (bf(v)_1 and bf(v)_2 and ... and bf(v)_k)
      &= (c bf(v)_1) and bf(v)_2 and ... and bf(v)_k \
      &= bf(v)_1 and (c bf(v)_2) and ... and bf(v)_k \
      &= ... = bf(v)_1 and bf(v)_2 and ... and (c bf(v)_k). $

  / Anticommutative axiom: Switching _any_ two vectors negates the whole thing:
    $ ... and bf(v) and ... and bf(w) and ... =
      - (... and bf(w) and ... and bf(v) and ...). $
]

Let's do an example in $Lam^3 RR^3$.
#todo[]

In analogy to earlier, @thm-2-wedge-basis is true with $2$ replaced by $k$.

#thm[
  $Lam^k V$ is $binom(n,k)$-dimensional.
] <thm-wedge-basis>


Again, we will have to defer the proof to @ch-pfwedge.

== Exercises
