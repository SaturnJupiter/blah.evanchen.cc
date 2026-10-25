#import "@local/evan:1.0.0":*

= Vector spaces

This is a pretty light chapter.
The point of it is to define what a vector space and a basis are.
These are intuitive concepts that you may already know.

== [TEXT] The definition of a field

I'll very informally define a ring/field here.
- A *ring* is a structure with a _commutative_
  addition and multiplication, as well as subtraction, like $ZZ$.
  It also has an additive identity $0$ and multiplicative identity $1$.
- If the multiplication is invertible like in $RR$ or $CC$,
  (meaning $1/x$ makes sense for any $x != 0$),
  then the ring is called a *field*.

Colloquially, we say that
#idea[
  A field is a structure where you can add, subtract, multiply, and divide.
]
In fact, if you replace "field" by "$RR$" everywhere in what follows,
you probably won't lose much.
It's customary to use the letter $k$ or $K$ for fields.

#example(title: [First examples of fields])[
  + $QQ$, $RR$, $CC$ are fields,
    since the notion $1/c$ makes sense in them.
  + If $p$ is a prime, then $ZZ slash p ZZ$ is a field,
    which we usually denote by $FF_p$.
]

#todo[Say a few words about $FF_2 = {0, 1}$ with $1 + 1 = 0$, since it's used as an example below.]

Finally, I should also mention:
- An *additive abelian group* is a structure
  with a commutative addition, as well as subtraction,
  plus an additive identity $0$.
  It doesn't have to have multiplication.
  A good example is $RR^3$ (with addition componentwise).

== [TEXT] Vector spaces

You intuitively know already that $RR^n$ is a "vector space":
its elements can be added together,
and there's some scaling by real numbers.
Let's develop this more generally.

Fix a field $k$.
Then informally,
#idea[
  A $k$-vector space is any structure where you can add two elements
  and scale by elements of $k$.
]
I'll give you the full definition in a moment,
but first, examples...

#ex[Quadratic polynomials, aka my favorite example][
  My favorite example of an $RR$-vector space is the
  set of polynomials of degree at most two, namely
  $ {a x^2 + b x + c | a, b, c in RR}. $
  Indeed, you can add any two quadratics, and multiply by constants.
  You can't multiply two quadratics to get a quadratic,
  but that's irrelevant --- in a vector space there need not
  be a notion of multiplying two vectors together.

  In a sense we'll define later, this vector space
  has dimension $3$ (as expected!).
] <ex-quadratic-vector-space>

#example(title: [All polynomials])[
  The set of _all_ polynomials with real coefficients is an
  $RR$-vector space, because you can _add any two polynomials_
  and _scale by constants_.
]

#example(title: [Euclidean space])[
  + The complex numbers
    $ {a + b i | a, b in RR} $
    form a real vector space. As we'll see later,
    it has "dimension $2$".
  + The real numbers $RR$ form a real vector space of dimension $1$.
  + The set of 3D vectors
    $ {(x, y, z) | x, y, z in RR} $
    forms a real vector space, because you can add any two triples
    component-wise. Again, we'll later explain
    why it has "dimension $3$".
]

#example(title: [More examples of vector spaces])[
  + The set $ QQ[sqrt(2)] = {a + b sqrt(2) | a, b in QQ} $
    has a structure of a $QQ$-vector space in the obvious fashion:
    one can add any two elements, and scale by rational numbers.
    (It is not an $RR$-vector space --- why?)
  + The set $ {(x, y, z) | x + y + z = 0 "and" x, y, z in RR} $
    is a $2$-dimensional real vector space.
  + The set of all functions $f : RR -> RR$ is also a real vector space
    (since the notions $f + g$ and $c dot f$ both make sense for $c in RR$).
]

#todo[Example of an $FF_2$-vector space, e.g. $FF_2^n$ as strings of $n$ bits.]

Now let me write the actual rules for how this multiplication behaves.
#definition[
  Let $k$ be a field.
  A $k$-*vector space* starts with an additive abelian group $V = (V, +)$
  whose identity is denoted $0 = 0_V$.
  We additionally specify a left multiplication by elements of $k$.
  This multiplication must satisfy the following properties
  for $r, r_1, r_2 in k$ and $v, v_1, v_2 in V$:
  #set enum(numbering: "(i)")
  + $r_1 dot (r_2 dot v) = (r_1 r_2) dot v$.
  + Multiplication is distributive, meaning
    $ (r_1 + r_2) dot v = r_1 dot v + r_2 dot v
      "and"
      r dot (v_1 + v_2) = r dot v_1 + r dot v_2. $
  + $1_k dot v = v$.
  + $0_k dot v = 0_V$.
    (This is actually extraneous;
    one can deduce it from the first three.)
  Its elements are called *vectors*
  and the members of $k$ are called *scalars*.
]

#remark(title: [Abuse of notation])[
  In the above, we're using the same symbol $+$ for the addition of $V$
  and the addition of $k$.
  Sorry about that, but it's kind of hard to avoid, and the point
  of the axioms is that these additions should be related.
  I'll try to remember to put $r dot v$ for the multiplication of the vector space
  and $r_1 r_2$ for the multiplication of $k$.
]

#ques[
  In @ex-quadratic-vector-space,
  I was careful to say "degree at most $2$" instead of "degree $2$".
  What's the reason for this?
  In other words, why is
  $ {a x^2 + b x + c | a, b, c in RR, a != 0} $
  not an $RR$-vector space?
]

#example(title: [Every field is its own vector space])[
  $RR$ can be thought of as an $RR$-vector space over itself.
  Can you see why?
  By the same reasoning,
  we see that _any_ field $k$ can be thought of
  as a $k$-vector space over itself.
]

== [TEXT] Direct sums

Let's return to @ex-quadratic-vector-space, and consider
$ V = {a x^2 + b x + c | a, b, c in RR}. $
Even though I haven't told you what a dimension is,
you can probably see that this vector space "should have" dimension $3$.
We'll get to that in a moment.

The other thing you may have noticed is that somehow
the $x^2$, $x$ and $1$ terms don't "talk to each other".
They're totally unrelated.
In other words, we can consider the three sets
$
  RR x^2 &:= {a x^2 | a in RR} \
  RR x &:= {b x | b in RR} \
  RR &:= {c | c in RR}.
$
In an obvious way, each of these can be thought of as a "copy" of $RR$.

Then $V$ quite literally consists of the "sums of these sets".
Specifically, every element of $V$ can be written _uniquely_
as the sum of one element from each of these sets.
This motivates us to write
$ V = RR x^2 plus.o RR x plus.o RR. $
The notion which captures this formally is the *direct sum*.

#definition[
  Let $V$ be a $k$-vector space.
  Let $V_1$ and $V_2$ be subsets of $V$ which are themselves $k$-vector spaces.
  Then we write $V = V_1 plus.o V_2$ and say $V$ is a *direct sum*
  of $V_1$ and $V_2$
  if every element from $V$ can be written uniquely as the sum
  of an element from $V_1$ and $V_2$.
] <def-vector-space-direct-sum>

#example(title: [Euclidean plane])[
  Take the vector space $RR^2 = {(x, y) | x in RR, y in RR}$.
  We can consider it as a direct sum of its $x$-axis and $y$-axis:
  $ X = {(x, 0) | x in RR} "and" Y = {(0, y) | y in RR}. $
  Then $RR^2 = X plus.o Y$.
]

This gives us a "top-down" way to break down vector spaces
into some disconnected components.

By applying this idea in reverse, we can also construct
new vector spaces as follows.
In a very unfortunate accident, the two names and notations for technically
distinct things are exactly the same.
#definition[
  Let $V$ and $W$ be $k$-vector spaces.
  We define the *direct sum* $V plus.o W$
  to be the $k$-vector space whose elements are pairs $(v, w) in V times W$.
  The operations are given by
  $ (v_1, w_1) + (v_2, w_2) = (v_1 + v_2, w_1 + w_2) $
  and
  $ r dot (v, w) = (r dot v, r dot w). $
]

For example, while we technically wrote $RR^2 = X plus.o Y$,
since each of $X$ and $Y$ is a copy of $RR$,
we might as well have written $RR^2 tilde.equiv RR plus.o RR$.

#remark(title: [Abuse of notation])[
  The above illustrates an abuse of notation in the way we write a direct sum.
  The symbol $plus.o$ has two meanings.
  - If $V$ is a _given_ space and $W_1$ and $W_2$ are subspaces,
    then $V = W_1 plus.o W_2$ means that
    "$V$ _splits_ as a direct sum $W_1 plus.o W_2$" in the way we defined above.
  - If $W_1$ and $W_2$ are two _unrelated_ spaces,
    then $W_1 plus.o W_2$ is _defined_ as the vector space whose _elements_
    are pairs $(w_1, w_2) in W_1 times W_2$.
  You can see that these definitions "kind of" coincide.
]

In this way, you can see that $V$ should be isomorphic
to $RR plus.o RR plus.o RR$;
we had $V = RR x^2 plus.o RR x plus.o RR$,
but the $1$, $x$, $x^2$ don't really talk to each other
and each of the summands is really just a copy of $RR$ at heart.

#definition[
  We can also define, for every positive integer $n$, the vector space
  $ V^(plus.o n) := underbrace(V plus.o V plus.o dots.c plus.o V, n "times"). $
]

== [TEXT] Linear independence, spans, and basis

The idea of a basis, the topic of this section,
gives us another way to capture the notion that
$ V = {a x^2 + b x + c | a, b, c in RR} $
is sums of copies of ${1, x, x^2}$.
This section should be very intuitive, if technical.
If you can't see why the theorems here "should" be true,
you're doing it wrong.

Let $V$ be a $k$-vector space now.
We define three very classical notions that you likely are already familiar with.
If not, fall upon your notion of Euclidean space or $V$ above.
#definition[
  A *linear combination* of some vectors $v_1, ..., v_n$
  is a sum of the form $r_1 v_1 + dots.c + r_n v_n$,
  where $r_1, ..., r_n in k$.
  The linear combination is called *trivial*
  if $r_1 = r_2 = dots.c = r_n = 0_k$, and *nontrivial* otherwise.
]
#definition[
  Let $v_1, ..., v_n$ be elements of a $k$-vector space $V$.
  - It is called *linearly independent* if there
    is no nontrivial linear combination with value $0_V$.
    (Observe that $0_V = 0 dot v_1 + 0 dot v_2 + dots.c + 0 dot v_n$
    is always true --- the assertion is that there is no other
    way to express $0_V$ in this form.)
  - It is called *spanning* if every $v in V$ can be written as
    a linear combination of the ${v_i}$.
  - It is called a *basis* (plural *bases*)
    if every $v in V$ can be written
    _uniquely_ as a linear combination of the ${v_i}$.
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
  + Let $V = {(x, y, z) | x + y + z = 0 "and" x, y, z in RR}$.
    Then we expect there to be a basis of size $2$, but unlike previous examples
    there is no immediately "obvious" choice.
    Some working examples include:
    - $(1, -1, 0)$ and $(1, 0, -1)$,
    - $(0, 1, -1)$ and $(1, 0, -1)$,
    - $(5, 3, -8)$ and $(2, -1, -1)$.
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
  Let $V$ be a vector space over some field $k$
  and take $e_1, ..., e_n in V$. The following are equivalent:
  #set enum(numbering: "(a)")
  + The $e_i$ form a basis.
  + The $e_i$ are spanning, but no proper subset is spanning.
  + The $e_i$ are linearly independent, but adding any other
    element of $V$ makes them not linearly independent.
] <thm-vector-best>
#proof[
  Straightforward, do it yourself if you like.
  The key point to notice is that you need to divide by scalars for the converse direction,
  hence $k$ is required to be a field
  for the implications (b) $==>$ (a) and (c) $==>$ (a).
]

#thm[Dimension theorem for vector spaces][
  If a vector space $V$ has a finite basis,
  then every other basis has the same number of elements.
] <thm-dimension-theorem>
#proof[
  We prove something stronger:
  Assume $v_1, ..., v_n$ is a spanning set
  while $w_1, ..., w_m$ is linearly independent. We claim that $n >= m$.
  #ques[
    Show that this claim is enough to imply the theorem.
  ]

  Let $A_0 = {v_1, ..., v_n}$ be the spanning set.
  Throw in $w_1$: by the spanning condition,
  $w_1 = c_1 v_1 + dots.c + c_n v_n$.
  There's some nonzero coefficient, say $c_n$.
  Thus $ v_n = 1/c_n w_1 - c_1/c_n v_1 - c_2/c_n v_2 - dots.c. $
  Thus $A_1 = {v_1, ..., v_(n-1), w_1}$ is spanning.
  Now do the same thing, throwing in $w_2$,
  and deleting some element of the $v_i$ as before to get $A_2$;
  the condition that the $w_i$ are linearly independent
  ensures that some $v_i$ coefficient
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

A basis $e_1, ..., e_n$ of $V$ is really cool
because it means that to specify $v in V$,
I only have to specify $a_1, ..., a_n in k$,
and then let $v = a_1 e_1 + dots.c + a_n e_n$.
You can even think of $v$ as $(a_1, ..., a_n)$.
To put it another way, if $V$ is a $k$-vector space we always have
$ V = e_1 k plus.o e_2 k plus.o dots.c plus.o e_n k. $

== [TEXT] Subspaces and picking convenient bases

#definition[
  Let $V$ be a $k$-vector space.
  A *subspace* $W$ of $V$ is a vector space $W$
  such that every element of $W$ is also an element of $V$.
]

#example(title: [Spans])[
  Let $V$ be a vector space and $v_1, ..., v_m$ be any vectors of $V$.
  The *span* of these vectors is defined as the set
  $ {a_1 v_1 + dots.c + a_m v_m | a_1, ..., a_m in k}. $
  Note that it is a subspace of $V$ as well!
]
#ques[
  Why is $0_V$ an element of the above example?
  In general, why must any subspace contain $0_V$?
]

Subspaces behave nicely with respect to bases.
#thm[Basis completion][
  Let $V$ be an $n$-dimensional space, and $V'$ a subspace of $V$.
  Then
  + $V'$ is also finite-dimensional.
  + If $e_1, ..., e_m$ is a basis of $V'$, then there exist
    $e_(m+1), ..., e_n$ in $V$ such that
    $e_1, ..., e_n$ is a basis of $V$.
] <thm-basis-completion>
#proof[
  Omitted, since it is intuitive and the proof is not that enlightening.
  (However, we will use this result repeatedly later on,
  so do take the time to internalize it now.)
]

== [EXER] Exercises

#prob[
  Let's say a _magic square_ is a $3 times 3$ matrix of real numbers
  where the sum of all diagonals, columns, and rows is equal, such as
  $mat(8, 1, 6; 3, 5, 7; 4, 9, 2)$.
  Find the dimension of the set of magic squares, as a real vector space under addition.
]
