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
  That is, we only allow scaling vectors by real numbers.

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

== [TEXT] The definition of basis

Our first goal will be to make precise an official definition of "dimension".
To do this we need to introduce the notion of a *basis*.

Let's go back to the favorite example
$ V = {a x^2 + b x + c | a, b, c in RR}. $
The basic idea is that we "$V$ has ${1,x,x^2}$ as a basis".
And we can quickly write a definition that makes this precise.

#definition(title: [Definition: Linear combination])[
  A *linear combination* of some vectors $bf(v)_1$, ..., $bf(v)_n$
  is a sum of the form $r_1 bf(v)_1 + dots.c + r_n bf(v)_n$,
  where $r_1, ..., r_n in RR$.
  The linear combination is called *trivial*
  if $r_1 = r_2 = dots.c = r_n = 0$, and *nontrivial* otherwise.
]

#definition(title: [Definition: Linear independence, spanning, basis])[
  Let $bf(v)_1$, ..., $bf(v)_n$ be elements of a vector space $V$.
  - It is called *linearly independent* if there
    is no nontrivial linear combination with value $bf(0)$.
    (Observe that $bf(0) = 0 dot bf(v)_1 + 0 dot bf(v)_2 + dots.c + 0 dot bf(v)_n$
    is always true --- the assertion is that there is no other
    way to express $bf(0)$ in this form.)
  - It is called *spanning* if every $bf(v) in V$ can be written as
    a linear combination of the ${bf(v)_i}$.
  - It is called a *basis* (plural *bases*)
    if every $bf(v) in V$ can be written
    _uniquely_ as a linear combination of the ${bf(v)_i}$.
  The same definitions apply for an infinite set, with the proviso
  that all sums must be finite.
]
So by definition, ${1, x, x^2}$ is a basis for $V$.
It's not the only one: ${2, x, x^2}$ and ${x + 4, x - 2, x^2 + x}$
are other examples of bases, though not as natural.
However, the set $S = {3 + x^2, x + 1, 5 + 2x + x^2}$ is not a basis;
it fails for two reasons:
- Note that
  $0 = (3 + x^2) + 2(x + 1) - (5 + 2x + x^2)$.
  So the set $S$ is not linearly independent.
- It's not possible to write $x^2$ as a sum of elements of $S$.
  So $S$ fails to be spanning.
With these new terms, we can say a basis is a linearly independent and spanning set.

#example(title: [More examples of bases])[
  + Regard $QQ[sqrt(2)] = {a + b sqrt(2) | a, b in QQ}$
    as a $QQ$-vector space.
    Then ${1, sqrt(2)}$ is a basis.
  + If $V$ is the set of all real polynomials,
    there is an infinite basis ${1, x, x^2, ...}$.
    The condition that we only use finitely many terms just says
    that the polynomials must have finite degree (which is good).
  + Let $V = {⟨x, y, z⟩ | x + y + z = 0 "and" x, y, z in RR}$.
    Then we expect there to be a basis of size $2$, but unlike previous examples
    there is no immediately "obvious" choice.
    Some working examples include:
    - $⟨1, -1, 0⟩$ and $⟨1, 0, -1⟩$,
    - $⟨0, 1, -1⟩$ and $⟨1, 0, -1⟩$,
    - $⟨5, 3, -8⟩$ and $⟨2, -1, -1⟩$.
]

#todo[Example of a basis over $FF_2$.]

#exer[
  Show that a set of vectors is a basis if and only if
  it is linearly independent and spanning.
  (Think about the polynomial example if you get stuck.)
]

Now we state a few results which assert
that bases in vector spaces behave as nicely as possible.
#thm[Maximality and minimality of bases][
  Let $V$ be a vector space
  and take $bf(v)_1, ..., bf(v)_n in V$. The following are equivalent:
  #set enum(numbering: "(a)")
  + The $bf(v)_i$ form a basis.
  + The $bf(v)_i$ are spanning, but no proper subset is spanning.
  + The $bf(v)_i$ are linearly independent, but adding any other
    element of $V$ makes them not linearly independent.
] <thm-vector-best>
#proof[
  Straightforward, do it yourself if you like.
]

#thm[Dimension theorem for vector spaces][
  If a vector space $V$ has a finite basis,
  then every other basis has the same number of elements.
] <thm-dimension-theorem>
#proof[
  We prove something stronger:
  Assume $bf(v)_1$, ..., $bf(v)_n$ is a spanning set
  while $bf(w)_1$, ..., $bf(w)_m$ is linearly independent. We claim that $n >= m$.
  #exer[
    Show that this claim is enough to imply the theorem.
  ]

  Let $A_0 = {bf(v)_1, ..., bf(v)_n}$ be the spanning set.
  Throw in $bf(w)_1$: by the spanning condition,
  $bf(w)_1 = c_1 bf(v)_1 + dots.c + c_n bf(v)_n$.
  There's some nonzero coefficient, say $c_n$.
  Thus $ bf(v)_n = 1/c_n bf(w)_1 - c_1/c_n bf(v)_1 - c_2/c_n bf(v)_2 - dots.c. $
  Thus $A_1 = {bf(v)_1, ..., bf(v)_(n-1), bf(w)_1}$ is spanning.
  Now do the same thing, throwing in $bf(w)_2$,
  and deleting some element of the $bf(v)_i$ as before to get $A_2$;
  the condition that the $bf(w)_i$ are linearly independent
  ensures that some $bf(v)_i$ coefficient
  must always not be zero.
  Since we can eventually get to $A_m$, we have $n >= m$.
]
#remark(title: [Generalization])[
  The theorem is true for an infinite basis as well
  if we interpret "the number of elements" as "cardinality".
  This is confusing on a first read through, so we won't elaborate.
]

The dimension theorem, true to its name,
lets us define the *dimension* of
a vector space as the size of any finite basis, if one exists.
When it does exist we say $V$ is *finite-dimensional*.
So for example,
$ V = {a x^2 + b x + c | a, b, c in RR} $
has dimension three, because ${1, x, x^2}$ is a basis.
That's not the only basis: we could as well have written
$ {a(x^2 - 4x) + b(x + 2) + c | a, b, c in RR} $
and gotten the exact same vector space.
But the beauty of the theorem is that no matter how we try
to contrive the generating set, we always will get exactly three elements.
That's why it makes sense to say $V$ has dimension three.

On the other hand, the set of all polynomials
$RR[x]$ is _infinite-dimensional_
(which should be intuitively clear).

A basis $bf(v)_1$, ..., $bf(v)_n$ of $V$ is really cool
because it means that to specify $bf(w) in V$,
I only have to specify $a_1, ..., a_n in RR$,
and then let $bf(w) = a_1 bf(v)_1 + dots.c + a_n bf(v)_n$.
You can even think of $bf(w)$ as $⟨a_1, ..., a_n⟩$.
To put it another way, we always have
$ V = RR bf(v)_1 plus.o RR bf(v)_2 plus.o dots.c plus.o RR bf(v)_n. $

== [TEXT] Subspaces and picking convenient bases

#definition(title: [Definition: Subspace])[
  Let $V$ be a vector space.
  A *subspace* $W$ of $V$ is a vector space $W$
  such that every element of $W$ is also an element of $V$.
]

#example(title: [Spans])[
  Let $V$ be a vector space and $bf(v)_1$, ..., $bf(v)_m$ be any vectors of $V$.
  The *span* of these vectors is defined as the set
  $ {a_1 bf(v)_1 + dots.c + a_m bf(v)_m | a_1, ..., a_m in RR}. $
  Note that it is a subspace of $V$ as well!
]
#exer[
  Why is $bf(0)$ an element of the above example?
  In general, why must any subspace contain $bf(0)$?
]

Subspaces behave nicely with respect to bases.
#thm[Basis completion][
  Let $V$ be an $n$-dimensional space, and $V'$ a subspace of $V$.
  Then
  #set enum(numbering: "(a)")
  + $V'$ is also finite-dimensional.
  + If $bf(v)_1$, ..., $bf(v)_m$ is a basis of $V'$, then there exist
    $bf(v)_(m+1)$, ..., $bf(v)_n$ in $V$ such that
    $bf(v)_1$, ..., $bf(v)_n$ is a basis of $V$.
] <thm-basis-completion>
#proof[
  Omitted, since it is intuitive and the proof is not that enlightening.
  (However, we will use this result repeatedly later on,
  so do take the time to internalize it now.)
]



== [SIDENOTE] If someone is telling you about a vector space $V$, it's their job to tell you how to add and scale <sec-full-def-vspace>


#definition(title: [Actual official definition: Vector space])[
  A *vector space* is a set $V$ equipped with an addition $+$
  and a multiplication by real numbers.
  The addition must satisfy the following properties
  for $bf(u), bf(v), bf(w) in V$:
  #set enum(numbering: "(i)")
  + $bf(v) + bf(w) = bf(w) + bf(v)$
    and $(bf(u) + bf(v)) + bf(w) = bf(u) + (bf(v) + bf(w))$.
  + There is a *zero vector* $bf(0) in V$ with $bf(v) + bf(0) = bf(v)$ for every $bf(v)$.
  + Every $bf(v)$ has an additive inverse $-bf(v)$ with $bf(v) + (-bf(v)) = bf(0)$.
  The multiplication must satisfy the following properties
  for $r, r_1, r_2 in RR$ and $bf(v), bf(v)_1, bf(v)_2 in V$:
  #set enum(numbering: "(i)", start: 4)
  + $r_1 dot (r_2 dot bf(v)) = (r_1 r_2) dot bf(v)$.
  + Multiplication is distributive, meaning
    $ (r_1 + r_2) dot bf(v) = r_1 dot bf(v) + r_2 dot bf(v)
      "and"
      r dot (bf(v)_1 + bf(v)_2) = r dot bf(v)_1 + r dot bf(v)_2. $
  + $1 dot bf(v) = bf(v)$.
  + $0 dot bf(v) = bf(0)$.
    (This is actually extraneous;
    one can deduce it from the others.)
  Its elements are called *vectors*
  and real numbers are called *scalars*.
  We write vectors in bold.
]
#example(title: [Examples with other scalars])[
  + The complex numbers $CC$ are a $CC$-vector space,
    and also a (real) vector space.
]

== [EXER] Exercises

#prob[
  Let's say a _magic square_ is a $3 times 3$ matrix of real numbers
  where the sum of all diagonals, columns, and rows is equal, such as
  $mat(8, 1, 6; 3, 5, 7; 4, 9, 2)$.
  Find the dimension of the set of magic squares, as a vector space under addition.
]
