#import "@local/evan:1.0.0":*

= Vector spaces

== [TEXT] Definition and examples of a vector space <sec-example-vspace>

We'll start with the following definition, which is actually a white lie.

#definition(title: [Provisional definition: Vector space])[
  A (real) *vector space* $V$ is any set obeying the following two requirements:

  - *Addition axiom*:
    If $bf(v)$ and $bf(w)$ are in $V$, so is $bf(v) + bf(w)$.
  - *Scaling axiom*:
    If $bf(v)$ is in $V$ and $c$ is a real number, then $c dot bf(v)$ is in $V$.

  The elements of $V$ are then referred to as "vectors".
]

I say this is a white lie because I haven't actually defined "addition"
$bf(v)+bf(w)$ or "scaling" yet. I will do this in @sec-full-def-vspace.
However, practically speaking in every example of a vector space we encounter,
it will be obvious what addition or scaling are intended to be.

#warning(title: [Warning: Multiplication of vectors is banned until Phase III])[
  In contrast, we do _not_ talk about multiplying two vectors yet,
  and in fact we explicitly prohibit this operation until Phase III
  (when we define a dot product).
  That is, at present, we *only* allow scaling vectors by real numbers.

  So in Phase I and II, any expression like $bf(v) bf(w)$ or
  $bf(v) dot bf(w)$ will always be considered a
  #link("https://web.evanchen.cc/upload/1802/tsafe-1802.pdf")[type error].
]

This means that _any_ kind of collection $V$ where the two rules above are satisfied
qualifies as a vector space.
This is an intentionally wide net.
In textbooks written by sane people, vector spaces are often restricted to $RR^n$
or its subspaces, in order to make things more concrete for beginners.
But that won't be good enough for us: for example, @sec-dets
(where we define the wedge product and determinant)
will rely critically on our ability to work in this generality.

Here is one example to start:

#example(title: [Quadratic polynomials, aka my favorite example])[
  My favorite example of a vector space is the
  set of polynomials of degree at most two in a variable $x$, namely
  $ V = {a x^2 + b x + c | a, b, c in RR}. $
  That is, in this example, the word "vector" refers to such a polynomial, like $x^2+5$
  or $6x+7$ or $0$ or $3x$,
  and the "vector space" $V$ is the set of all such vectors.
]

For this example $V$, we can check the two axioms in the definition above are satisfied:

1. When you add two polynomials in $V$, you get another polynomial in $V$:
   for example if $bf(v) = x^2+5$ and $bf(w) = 6x+7$, then
   $ bf(v) + bf(w) = (x^2+5) + (6x+7) = x^2+6x+12 in V $
   is also an element of $V$.
2. When you scale a polynomial in $V$ by a real number, you get another polynomial in $V$:
   for example if $bf(v) = x^2+5$ and $c = 8$, then
   $ c dot bf(v) = 8 (x^2+5) = 8x^2 + 40 in V $
   is also an element of $V$.

From the way $V$ is written, you probably already have a hunch this vector space
has "dimension $3$", in the sense "it takes three real numbers to specify an element of $V$".
In general, the correct instinct is "the dimension of a vector space $V$ is
the number of real numbers needed to specify a vector in $V$".
By the end of this chapter, we'll make this notion precise.

#exer[
  In the quadratic polynomial example,
  I was careful to say "degree at most $2$" instead of "degree $2$".
  Indeed, the set
  $ S = {a x^2 + b x + c | a, b, c in RR, a != 0} $
  fails both axioms in our definition.
  Give a counterexample for each axiom.
]

#example(title: [Further examples of vector spaces])[
  Like in the previous example, we'll mention what the dimension of each example turns out to be,
  to test your instincts (even though we haven't defined dimension officially yet).

  + The complex numbers $CC = {a + b i | a, b in RR}$ are a vector space too.
    (The sum of two complex numbers is a complex number;
    scaling a complex number by a real number gives a complex number.)
    It'll turn out to be $2$-dimensional.

  + The real numbers $RR$ form a vector space of dimension $1$.
  + Three-dimensional Euclidean space $RR^3$, defined by
    $ RR^3 := {⟨x,y,z⟩ | x, y, z in RR} $
    forms a $3$-dimensional vector space.
  + More generally, $n$-dimensional Euclidean space $RR^n$ defined by
    $ RR^n := {⟨x_1,...,x_n⟩ | x_1, ..., x_n in RR} $
    forms an $n$-dimensional vector space.
]

#example(title: [Important example: the plane $x+y+z=0$])[
  One important further example is
  $ V = {⟨x, y, z⟩ | x + y + z = 0 "and" x, y, z in RR} $
  which is the set of triples of real numbers $⟨x,y,z⟩$ such that $x+y+z=0$.
  For example, $⟨3,4,-7⟩$ is a vector in $V$, as is $⟨2,-8,6⟩$, as is the sum
  $ ⟨3,4,-7⟩ + ⟨2,-8,6⟩ = ⟨5,-4,-1⟩. $

  There are a few equivalent ways to write $V$, such as (among others):
  $ V &= {⟨x,y,-(x+y)⟩ | x,y in RR} \
    V &= {⟨x,-(x+z),z⟩ | x,z in RR} \
    V &= {⟨-(y+z),y,z⟩ | y,z in RR}. $
  However, all of them have the property that there are two variables.
  So we ought to suspect $dim V = 2$, and again, at the end of this chapter, we'll prove it.
]
#exer[
  Write down a proof that the vector space $V$ above satisfies the two axioms.
]
#exer[
  Consider instead the set
  $ S = {⟨x, y, z⟩ | x + y + z = 1 "and" x, y, z in RR}. $
  This set $S$ fails _both_ requirements to be a vector space.
  Find a counterexample for each.
]

#example(title: [Examples of infinite-dimensional vector spaces])[
  Here are some examples that can be said to be _infinite-dimensional_.
  (However, this book will mostly focus on finite-dimensional vector spaces.)

  + The set of _all_ polynomials with real coefficients is a vector space.
  + The set of all functions $f : RR -> RR$ is also a vector space.
  + The set of all _continuous_ functions $f : RR -> RR$ is also a vector space.
  + The set of all _differentiable_ functions $f : RR -> RR$ is also a vector space.
]

== [TEXT] The definition of basis <sec-basis>

Our first goal will be to make precise an official definition of "dimension".
To do this we need to introduce the notion of a *basis*.

Let's go back to the favorite example
$ V = {a x^2 + b x + c | a, b, c in RR}. $
The basic idea is that we "$V$ has ${1,x,x^2}$ as a basis".
And we can quickly write a definition that makes this precise.

#definition(title: [Definition: Linear combination])[
  Suppose $S = {bf(v)_1, ..., bf(v)_n}$ is a finite set of vectors.
  A *linear combination* of some vectors is a sum of the form $r_1 bf(v)_1 + dots.c + r_n bf(v)_n$,
  where $r_1, ..., r_n in RR$.
  The linear combination is called *trivial*
  if $r_1 = r_2 = dots.c = r_n = 0$, and *nontrivial* otherwise.
]
Colloquially, the way you should think of this in your head is:
#align(center)[
  "A linear combination of a set $S$ is a vector you can build out of things in $S$."
]
Some complications arise if $S$ is infinite.
We defer that discussion to @sec-infinite-lincomb.

#definition(title: [Definition: Basis])[
  A *basis* for a vector space $V$ is a set of elements
  $bf(v)_1$, ..., $bf(v)_n$ such that
  every element of $V$ is a linear combination of $bf(v)_i$ in _exactly one way_.
]

Let's give a few examples.

#example[
  - For $V = { a x^2 + b x + c | a,b,c in RR }$,
    the set ${1, x, x^2}$ form a basis of $V$ by definition.

  - For $V = RR^2$ the standard basis vectors $bf(e)_1 = ⟨1,0⟩$ and $bf(e)_2 = ⟨0,1⟩$
    are a basis. Indeed, given any $⟨x,y⟩ in RR^2$, the unique combination is
    $ vec(x,y) = x vec(1,0) + y vec(0,1). $

  - For $V = RR^n$,
    the standard basis vectors $bf(e)_1$, ..., $bf(e)_n$
    (defined in @sec-notation) are a basis.

  - The most interesting example we've encountered is the plane
    $ V = {⟨x, y, z⟩ | x + y + z = 0 "and" x, y, z in RR}. $
    Here, it is not immediately obvious what the basis should be.
    If one adopts $ V = {⟨x,y,-(x+y)⟩ | x,y in RR} $
    then one example of a basis would be the two vectors $⟨1,0,-1⟩$ and $⟨0,1,-1⟩$.
]

#exer[
  In the last example, convince yourself that $⟨1,0,-1⟩$ and $⟨0,1,-1⟩$
  do form a basis for the plane $x+y+z=0$.

  Then, give a different example of a basis that looks as different as possible.
]

There is a second way to define a basis.
Recall that in the definition we just gave,
we want every vector to be represented as a linear combination in _exactly one_ way.
That's a strong requirement, and when trying to work with proofs,
it will often be easier to take it in two halves:
$ "exactly one" = "at least once (existence)" + "at most once (uniqueness)". $
There are words for each of these two halves.

#definition(title: [Definition: Linear independence, spanning, basis])[
  Let $bf(v)_1$, ..., $bf(v)_n$ be elements of a vector space $V$.

  - It is called *spanning* if every $bf(v) in V$ can be written as
    a linear combination of the ${bf(v)_i}$.

  - It is called *linearly independent* if there
    is no nontrivial linear combination with value $bf(0)$.
    (Observe that $bf(0) = 0 dot bf(v)_1 + 0 dot bf(v)_2 + dots.c + 0 dot bf(v)_n$
    is always true --- the assertion is that there is no other
    way to express $bf(0)$ in this form.)
]

#propn[
  Let $bf(v)_1$, ..., $bf(v)_n$ be elements of a vector space $V$.
  Then ${bf(v)_i}$ form a basis if and only it is both spanning and linearly independent.
] <propn-basis-iff>
#todo[write proof]

== [TEXT] The many possible bases of each vector space

For this discussion let's specialize to $RR^2$.
We know of course that $bf(e)_1 = vec(1,0)$ and $bf(e)_2 = vec(0,1)$ form a standard basis.
However, what I want to convince you now is that this choice
of standard basis is mostly _convenient_ but otherwise not special.
In fact, I claim that if I pull two random vectors in $RR^2$ out of a hat,
they're almost certainly going to form a basis.

So for this narrative, let's consider $bf(v)_1 := vec(1,2)$ and $bf(v)_2 := vec(3,4)$.
I want to convince you this is a basis.
Let's walk through this with some numbers first:

#exer[
  - Let's pick another random vector in $RR^2$ like $⟨67,420⟩$.
    Prove that there exists a unique pair of real numbers $(a,b)$ such that
    $ vec(67,420) = a vec(1,2) + b vec(3,4). $

  - Redo the previous part with $67$ and $420$ replaced by two variables $x$ and $y$.
    That is, given two real numbers $x$ and $y$, prove that
    there exists a unique pair of real numbers $(a,b)$ for that $(x,y)$ satisfying
    $ vec(x,y) = a vec(1,2) + b vec(3,4). $
    Conclude that $vec(1,2)$ and $vec(3,4)$ are a basis of $RR^2$.
] <exer-1234-67-420>

We could also replace $1$, $2$, $3$, $4$ with four variables,
to get a six-variable algebra calculation.
Although this exercise is starred, it requires only careful bookkeeping.
As long as you aren't afraid of six variables, there's no "trick" to it.
From start to finish, there is only thing you can do.
#exerstar[
  Let $a$, $b$, $c$, $d$ be real numbers.
  Prove that $vec(a,b)$ and $vec(c,d)$ form a basis of $RR^2$ if and only if
  $ a d - b c != 0. $
  Do so directly from the definition of basis, without quoting any results from later on.
] <exer-R2-abcd>

So in fact for $RR^2$ we know how to describe exactly what the possible bases are?
Unless... why did we only look at the case of two elements?

== [TEXT] Dimension

Well, if you have common sense, you might have instinctively known this
without even realizing it.
There's no way a single vector could span $RR^2$,
and three vectors is too many: you'd never satisfy linear independence.
#exer[
  If you don't believe the previous sentence, try enough examples until you do.
]

The general phenomenon is true: *any two bases have the same number of elements*.
And we can already prove this, and more.

#thm[Steinitz exchange lemma][
  Let $V$ be a vector space. Suppose that

  - $bf(v)_1$, ..., $bf(v)_n$ is a spanning set;
  - $bf(w)_1$, ..., $bf(w)_m$ is a linearly independent set.

  Then $n >= m$.
]

That means spanning sets are always at least as large as linearly independent sets.

#proof[
  The overall strategy is to start with the original spanning set of $n$ vectors,
  then do $m$ replacements.
  In the $j$th step, we replace one of the $bf(v)_i$ with a $bf(w)_j$
  while ensuring that the resulting $n$ vectors are still spanning.
  If we can do this $m$ times, we're guaranteed that $n >= m$,
  because every $bf(w)_j$ is replacing a different $bf(v)_i$.

  Here are the details.

  Let $A_0 = {bf(v)_1, ..., bf(v)_n}$ be the initial spanning set.
  Throw in $bf(w)_1$: by the spanning condition,
  $bf(w)_1 = c_1 bf(v)_1 + dots.c + c_n bf(v)_n$.
  There's some nonzero coefficient; let's suppose it's $c_n$.
  Thus $ bf(v)_n = 1/c_n bf(w)_1 - c_1/c_n bf(v)_1 - c_2/c_n bf(v)_2 - dots.c. $
  Thus $A_1 = {bf(v)_1, ..., bf(v)_(n-1), bf(w)_1}$ is spanning too, completing the first step.

  For the second step, we do the same thing again: throw in $bf(w)_2$,
  deleting some (other) $bf(v)_i$.
  This gives a new set $A_2$; we then repeat to get $A_3$, $A_4$, ..., $A_m$.
  The condition that the $bf(w)_j$ are linearly independent
  ensures that some $bf(v)_i$ coefficient must always not be zero.

  The total number of vectors in the set never changes,
  so $A_m$ is still a set of $n$ vectors.
  But it contains every $bf(w)_j$ now, all $m$ of them, so $n >= m$.
]

From this we can conclude:

#thm[Dimension theorem][
  Suppose $V$ is a vector space and $bf(v)_1$, ..., $bf(v)_n$ is some basis.
  Then any other basis has $n$ elements.
] <thm-dimension>
#proof[
  If $bf(w)_1$, ..., $bf(w)_m$ is another basis,
  then apply Steinitz exchange lemma twice
  (flipping the roles the second time around) to get both $m >= n$ and $n >= m$.
  It follows that $n = m$.
]

We can thus finally define "dimension".

#defn[
  Suppose $V$ is a vector space and $bf(v)_1$, ..., $bf(v)_n$ is some basis.
  Then the *dimension* of $V$, denoted $dim V$, is defined as $n$.
  (By @thm-dimension, this definition makes sense;
  it doesn't depend on which basis we choose.)
]

== [TEXT] The 50%-off proposition if you know the dimension

If you did @exer-R2-abcd, you had to work pretty hard to verify an intuitive fact.
However, now that we have the concept of dimension,
we can state some convenience propositions that make @exer-R2-abcd much easier.
For example, if you're trying to prove something is a basis,
and you already know the dimension of the space,
then @propn-50-off-basis lets you skip half of the work:
you only have to prove one of the two requirements in @propn-basis-iff.

#propn[50% off all bases if you know the dimension][
  Let $V$ be an $n$-dimensional vector space.

  - If $bf(v)_1$, ..., $bf(v)_n$ are spanning, they they form a basis.
  - If $bf(v)_1$, ..., $bf(v)_n$ are linearly independent, they they form a basis.
] <propn-50-off-basis>

#todo[Write proof]

This makes @exer-R2-abcd much easier.

#proof(supplement: [Solution to @exer-R2-abcd using @propn-50-off-basis])[
  Note that:

  - $RR^2$ is a $2$-dimensional vector space, because $vec(1,0)$ and $vec(0,1)$ form a basis.
  - Hence by @propn-50-off-basis, $vec(a,b)$ and $vec(c,d)$ are a basis if and only if
    they are linearly independent; the "spanning" condition comes for free now.
  - When would $vec(a,b)$ and $vec(c,d)$ _not_ be linearly independent?
    Well, a dependence is equivalent to saying there are constants $k_1$ and $k_2$,
    not both zero, such that
    $ k_1 vec(a,b) = k_2 vec(c,d). $
  - This is equivalent to $vec(a,b)$ and $vec(c,d)$ being multiples of each other.
  - $vec(a,b)$ and $vec(c,d)$ are multiples of each other if and only if
    we have a common ratio $a : c = b : d$.
    (We have to be a little careful here about division by zero.)
    This is equivalent to $a d - b c = 0$.

  Hence, the proof is complete.
]

Here's some practice with the plane $x+y+z=0$ from before:

#exer[
  Show that $⟨5, 3, -8⟩$ and $⟨2, -1, -1⟩$ form a basis of the plane
  $ V = {⟨x, y, z⟩ | x + y + z = 0 "and" x, y, z in RR}. $
]

== [SIDENOTE] Abstract vector spaces <sec-full-def-vspace>

One of the important philosophies I tried to drive home with this chapter
is that anything is a vector space as long as it satisfies the axioms
we listed in @sec-example-vspace.
But I told you that was a white lie, because I never explained how to add or scale.
It just happened that for all the examples we've encountered,
the addition or scaling was something you were already familiar with.
That will remain true for the rest of these notes,
but I may as well tell you the full truth if you want to know it.

=== Concreteness versus wishlists

Here's some context that might help you as you progress in math.
In high school, you often saw concrete definitions of the shape "[new term] *is* [this thing]".
For example, a polynomial *is* a sum of the form $sum c_k x^k$,
or the derivative $f'(x)$ *is* the value of $lim_(h -> 0) (f(x+h)-f(x)) / h$, and so on.

As you progress further in undergraduate mathematics,
*you will increasingly often replace "is" with "satisfying"*.
Rather than concrete definitions like in high school,
your professors will instead tell you a wishlist of properties,
and any object that passes the wishlist is covered by the definition.#footnote[If
  you've written code before,
  one possible analogy is "mathematical #link("https://en.wikipedia.org/wiki/API")[API]".
  For example, suppose I run an online school,
  and I'm using #link("https://docs.stripe.com/api")[Stripe API] to handle credit card payments.
  Stripe's documentation makes me some promises like,
  when I call `redirectToCheckout` in this way, this will happen.
  Importantly, I never know or care how Stripe's server is written.
  I only care about the promises made by the documentation;
  the exact details of Stripe's inner workings become irrelevant.]

Our definition of vector space in @sec-example-vspace is an example of this.
Rather than say, "a vector space *is* [specific concrete object]",
we instead said "a vector space is *anything which satisfies* [two axioms]".
That is, we come up with a wishlist of the _properties_ that we can use,
without telling you necessarily how the object is built.
That means we can write theorems like @thm-dimension which will apply in
_every situation where our axioms hold_.
By taking the wishlist approach rather than the
rather than only predefined ones like $RR^n$.

=== The axioms of addition and scaling

The punch line is that if you look at how a vector space is defined in an
abstract algebra textbook, they go one step further than this book:
they _also_ use a wishlist-based definition of addition and scaling.
Here's the full definition:

#definition(title: [Actual official definition: Vector space axioms])[
  A *vector space* is a set $V$ equipped with an addition $+$
  and a multiplication by real numbers.

  Addition must accept two vectors in $V$ and output a vector in $V$.
  The addition is required to satisfy the following axioms:

  #set enum(numbering: "(i)")
  + $bf(v) + bf(w) = bf(w) + bf(v)$.
  + $(bf(u) + bf(v)) + bf(w) = bf(u) + (bf(v) + bf(w))$.
  + There is a zero vector $bf(0) in V$
    satisfying $bf(v) + bf(0) = bf(v)$ for every $bf(v)$.
  + Every $bf(v)$ has an additive inverse $- bf(v)$ with $bf(v) + (-bf(v)) = bf(0)$.

  Scalar multiplication must accept a real number
  plus a vector in $V$ and output a vector in $V$.
  The multiplication is required to satisfy the following axioms:

  #set enum(numbering: "(i)", start: 5)
  + $r_1 dot (r_2 dot bf(v)) = (r_1 r_2) dot bf(v)$.
  + Multiplication is distributive, meaning
    $ (r_1 + r_2) dot bf(v) = r_1 dot bf(v) + r_2 dot bf(v)
      "and"
      r dot (bf(v)_1 + bf(v)_2) = r dot bf(v)_1 + r dot bf(v)_2. $
  + $1 dot bf(v) = bf(v)$.
]

What this means is that if someone is telling you about a _specific_ vector space $V$,
and you want a full description, it's technically their job to tell you how to add and scale.

This level of abstraction will be overkill for us.
In this book, we won't have a need for any non-obvious addition operations:
we will only use the "obvious" ones.

=== Example: $RR^n$

For example, in $RR^n$, the addition operation is the obvious component-wise one:
$ vec(x_1, dots.v, x_n) + vec(y_1, dots.v, y_n) :=
  vec(x_1 + y_1, dots.v, x_n + y_n). $
The scaling operation is also the obvious component-wise one:
$ c dot vec(x_1, dots.v, x_n) := vec(c x_1, dots.v, c x_n). $
Again, these are definitions.

Strictly speaking, to officially confirm $RR^n$ is a vector space,
I would then have to manually verify seven axioms (i)-(vii) above are true.
This is almost tautological; they follow from the corresponding axioms about real numbers.
For example, because addition of real numbers is commutative,
it follows directly (by looking at each component)
that adding two vectors in $RR^n$ is commutative too. And so on.

My sense is asking a student to verify these seven axioms for every vector space they encounter
would be more distracting than helpful for less experienced undergraduates.
That's why this book restricts attention to "obvious" addition and scaling operations,
where the truth of the axioms is taken for granted.

== [TEXT] Linear combinations of infinite sets <sec-infinite-lincomb>

Let's go back briefly to the definition of a linear combination.
There is an annoying technical point for infinite sets $S$ that we mention here,
though it won't come up that often.

In general, we don't ever allow sums with infinitely many terms in these notes.
(As mathematicians, we're generally scared of infinity,
because it makes definitions harder to think about.)
So if we have an infinite set $S$ of vectors,
we instead say that a linear combination of $S$ is a sum built out of _finitely_ many vectors in $S$.
Here's the official definition:

#definition(title: [Definition: Linear combination])[
  Let $S$ be a set of vectors (either finite or infinite) in a vector space $V$.
  A linear combination of $S$ is a sum of the form
  $ r_1 bf(v)_1 + dots.c + r_k bf(v)_k $
  where $k$ is a finite nonnegative integer,
  $r_1, ..., r_k in RR$ and $bf(v)_1, ..., bf(v)_k in S$.
]
The difference here is that we are only sampling $k$ of the vectors from $S$.

- When $S = {bf(v)_1, ..., bf(v)_n}$ was finite,
  this distinction was irrelevant because you could always just pick $k = n$.
  If you have a vector you don't want to use, just set the coefficient to $0$.
  So this definition is not any different from the one we saw in @sec-basis.

- However, if $S$ is infinite, the distinction now actually matters.
  The sum can never sample all the vectors in $S$;
  you are using just a finite subset at any moment.

Anyway, the good news is most of the time we are going to only work with finite sets $S$
when we take about things like linear combinations or choosing a basis.
Thus this distinction can be mostly swept under the rug.

== [RECAP] Recap

#todo[write a recap]

== [EXER] Exercises

#exer[
  Let $V = { a x^2 + b x + c | a,b,c in RR }$ be the vector space
  of real polynomials of degree at most $2$.
  Decide whether each of the following sets is a basis or not:

  - $1$, $-x$, and $10x^2$.
  - $1$, $x+1$, and $x^2+x+1$.
  - $6x+7$, $4x+20$, and $x^2+13x+37$.
  - $x^2 + 3$, $x + 1$, and $x^2 + 2x + 5$.
]

#exer[
  Define
  $ V = {⟨x_1, x_2, ..., x_(100)⟩ | x_1 + x_2 + ... + x_(100) = 0}. $
  Show that $V$ forms a vector space, and calculate its dimension.
]

#exer[
  Show that the set of $3 times 3$ matrices forms a vector space,
  and that it is $9$-dimensional.
]

#exer[
  Let $V$ be a vector space
  and take $bf(v)_1, ..., bf(v)_n in V$.
  Prove that the following statements are equivalent:
  #set enum(numbering: "(a)")
  + The $bf(v)_i$ form a basis.
  + The $bf(v)_i$ are spanning, but no proper subset is spanning.
  + The $bf(v)_i$ are linearly independent, but adding any other
    element of $V$ makes them not linearly independent.
]

#exerstar[Napkin 9C][
  Let's say a _magic square_ is a $3 times 3$ matrix of real numbers
  where the sum of all diagonals, columns, and rows is equal, such as
  $ mat(8, 1, 6; 3, 5, 7; 4, 9, 2). $
  Show that the set of magic squares forms a vector space
  and calculate its dimension.
]
