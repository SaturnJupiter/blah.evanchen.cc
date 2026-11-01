#import "@local/evan:1.0.0":*

= Direct sums

#todo[write this section]
#todo[probably scope to just internal directed sum]

Let's return to the quadratic polynomial example, and consider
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

#definition(title: [Definition: Direct sum of subspaces])[
  Let $V$ be a vector space.
  Let $V_1$ and $V_2$ be subsets of $V$ which are themselves vector spaces.
  Then we write $V = V_1 plus.o V_2$ and say $V$ is a *direct sum*
  of $V_1$ and $V_2$
  if every element from $V$ can be written uniquely as the sum
  of an element from $V_1$ and $V_2$.
]

#example(title: [Euclidean plane])[
  Take the vector space $RR^2 = {⟨x, y⟩ | x in RR, y in RR}$.
  We can consider it as a direct sum of its $x$-axis and $y$-axis:
  $ X = {⟨x, 0⟩ | x in RR} "and" Y = {⟨0, y⟩ | y in RR}. $
  Then $RR^2 = X plus.o Y$.
]

This gives us a "top-down" way to break down vector spaces
into some disconnected components.

By applying this idea in reverse, we can also construct
new vector spaces as follows.
In a very unfortunate accident, the two names and notations for technically
distinct things are exactly the same.
#definition(title: [Definition: Direct sum of two spaces])[
  Let $V$ and $W$ be vector spaces.
  We define the *direct sum* $V plus.o W$
  to be the vector space whose elements are pairs $(bf(v), bf(w)) in V times W$.
  The operations are given by
  $ (bf(v)_1, bf(w)_1) + (bf(v)_2, bf(w)_2) = (bf(v)_1 + bf(v)_2, bf(w)_1 + bf(w)_2) $
  and
  $ r dot (bf(v), bf(w)) = (r dot bf(v), r dot bf(w)). $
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
    are pairs $(bf(w)_1, bf(w)_2) in W_1 times W_2$.
  You can see that these definitions "kind of" coincide.
]

In this way, you can see that $V$ should be isomorphic
to $RR plus.o RR plus.o RR$;
we had $V = RR x^2 plus.o RR x plus.o RR$,
but the $1$, $x$, $x^2$ don't really talk to each other
and each of the summands is really just a copy of $RR$ at heart.
