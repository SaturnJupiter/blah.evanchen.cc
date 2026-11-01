#import "@local/evan:1.0.0":*

= Linear maps

Now we're about to see linear maps, the structure preserving maps
between vector spaces. Can you guess the definition?

== [TEXT] Definition and examples <sec-linmap-def>

#definition(title: [Definition: Linear map])[
  Let $V$ and $W$ be vector spaces.
  A *linear map* is a map $T : V -> W$ such that:
  #set enum(numbering: "(i)")
  + We have $T(bf(v)_1 + bf(v)_2) = T(bf(v)_1) + T(bf(v)_2)$
    for any $bf(v)_1, bf(v)_2 in V$.
  + For any $a in RR$ and $bf(v) in V$, $T(a dot bf(v)) = a dot T(bf(v))$.
  If this map is a bijection (equivalently, if it has an inverse),
  it is an *isomorphism*.
  We then say $V$ and $W$ are *isomorphic*
  vector spaces and write $V tilde.equiv W$.
]

#example(title: [Examples of linear maps])[
  + For any vector spaces $V$ and $W$ there is a trivial linear map sending everything to $bf(0) in W$.
  + For any vector space $V$, there is the identity isomorphism $op("id") : V -> V$.
  + The map $RR^3 -> RR$ by $⟨a, b, c⟩ |-> 4a + 2b + c$ is a linear map.
  + Let $V$ be the set of real polynomials of degree at most $2$.
    The map $RR^3 -> V$ by $⟨a, b, c⟩ |-> a x^2 + b x + c$ is an _isomorphism_.
  + Let $V$ be the set of real polynomials of degree at most $2$.
    The map $V -> RR$ by $a x^2 + b x + c |-> 9a + 3b + c$
    is a linear map, which can be described as "evaluation at $3$".
  + Let $W$ be the set of functions $RR -> RR$.
    The evaluation map $W -> RR$ by $f |-> f(0)$ is a linear map.
  + There is a map of $QQ$-vector spaces $QQ[sqrt(2)] -> QQ[sqrt(2)]$
    called "multiply by $sqrt(2)$"; this map sends $a + b sqrt(2) |-> 2b + a sqrt(2)$.
    This map is an isomorphism, because it has an inverse "multiply by $1 / sqrt(2)$".
]

#example(title: [Examples of linear transformations])[
  The following are all linear transformations from $RR^2$ to $RR^2$:

  - The constant function where $T(bf(v)) = bf(0)$ for every vector $bf(v)$.
  - Projection onto the $x$-axis: $T(vec(x,y)) = vec(x,0)$.
  - Rotation by an angle.
  - Reflection across a line.
  - Projection onto the line $y = x$.
  - Multiplication by any $2 times 2$ matrix, e.g. the formula
    $ T(vec(x,y)) = vec(x+2y,3x+4y) $
    is a linear transformation too.
]
#tip[
  Note that $T(bf(0)) = bf(0)$ in any linear transformation.
]

In the expression $T(a dot bf(v)) = a dot T(bf(v))$, note that the first $dot$ is the multiplication of $V$
and the second $dot$ is the multiplication of $W$.
Note that this notion of isomorphism really only cares about the size of the basis:
#propn[$n$-dimensional vector spaces are isomorphic][
  If $V$ is an $n$-dimensional vector space, then
  $V tilde.equiv RR^n$.
]
#exer[
  Let $bf(v)_1$, ..., $bf(v)_n$ be a basis for $V$.
  What is the isomorphism?
  (Your first guess is probably right.)
]
#remark[
  You could technically say that all finite-dimensional vector
  spaces are just $RR^n$ and that no other space is worth
  caring about.
  But this seems kind of rude.
  Spaces often are more than just triples: $a x^2 + b x + c$ is a polynomial,
  and so it has some "essence" to it that you'd lose if you
  compressed it into $⟨a, b, c⟩$.

  Moreover, a lot of spaces, like the set of vectors $⟨x, y, z⟩$ with $x + y + z = 0$,
  do not have an obvious choice of basis.
  Thus to cast such a space into $RR^n$
  would require you to make arbitrary decisions.
]

== [TEXT] Linear maps are determined by a basis <sec-lintransf-def>

The important principle to understand is that if you know the values of a transformation $T$
at enough points, you can recover the rest.

Here's an easy example to start:

#sample[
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
#sample[
  If $T : RR^2 -> RR^2$ is a linear transform and it's given that
  $ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4) $
  what is $T( vec(50, 70) )$?
]
#soln[
  $ T( vec(50, 70) ) = 50 vec(1,3) + 70 vec(2,4) = vec(190, 430). #qedhere $
]

More generally, the second question shows that if you know
$T( vec(1,0) )$ and $T( vec(0,1) )$
you ought to be able to _calculate_ the output of $T$ at any other vector like $vec(50,70)$.
We record this as @t-apply:
#eqn[
  $ T( vec(a,b) ) = a T( vec(1,0) ) + b T( vec(0,1) ). $
  <t-apply>
]

More generally, from understanding the solution to the above two questions,
you should understand the following important statement that we'll use over and over.

#memo[
  Let $T : RR^n -> RR^m$ be a linear transformation.
  If you know the outputs $T$ on a basis,
  then you can deduce the value of $T$ at any other input.
]

For now "basis" refers to just the $n$ vectors $ee_1$, ..., $ee_n$.
But later on we will generalize this notion to some other settings too.

== [RECIPE] Matrix encoding

A _matrix_ is a way of _encoding_ the _outputs_ of $T$ using as few numbers as possible.
That is:

#definition(title: [Definition: Matrix encoding])[
  A matrix *encodes all outputs* of a linear transformation $T$
  by *writing the outputs* of $T(ee_1)$, ..., $T(ee_n)$ as a list of *column vectors*.
]

For example, if you had $T : RR^2 -> RR^2$ with
$ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4)
  <==> T " encoded as " mat(1,2;3,4). $

To put this into recipe form:
#recipe(title: [Recipe for encoding a transformation])[
  Given a transformation $T : RR^n -> RR^m$, to encode it as a matrix:

  1. Compute $T(ee_1)$ through $T(ee_n)$ and write them as column vectors.
  2. Glue them together to get an $m times n$ array of numbers.
]

Here's more examples.

#sample[
  Let $T : RR^2 -> RR^2$ be projection onto the $x$-axis.
  Write $T$ as a $2 times 2$ matrix.
]
#soln[
  Note that
  $ T(vec(1,0)) = vec(1,0) #h(2em) T(vec(0,1)) = vec(0,0). $
  Glue these together and output $T$ as the matrix $ T = mat(1,0;0,0). #qedhere $
]
#remark[
  You might note that indeed multiplication by the encoded matrix
  $ mat(1,0;0,0) vec(x,y) = vec(x,0). $
  matches what you expect: $vec(x,0)$ is indeed the projection of $vec(x,y)$ onto the $x$-axis!
  And this works for every linear transformation.
  This is so important I'll say it again next section, just mentioning it here first.
]

#sample[
  Let $T : RR^2 -> RR^2$ be reflection around the line $y = x$.
  Write $T$ as a $2 times 2$ matrix.
]
#soln[
  Note that
  $ T(vec(1,0)) = vec(0,1) #h(2em) T(vec(0,1)) = vec(1,0). $
  Glue these together and output $T$ as the matrix $ T = mat(0,1;1,0). #qedhere $
]

#sample[
  Let $T : RR^2 -> RR^2$ be counterclockwise rotation around the origin by $30 degree$.
  Write $T$ as a $2 times 2$ matrix.
]
#figure(
  image("../figures/matrix-rot.svg", width: auto),
  caption: [Rotation by $30$ degrees.],
) <fig-rotate-30>
#soln[
  See @fig-rotate-30.
  By looking at the unit circle, we see that
  $ T(ee_1) = vec(cos 30 degree, sin 30 degree) = (sqrt(3)/2, 1/2). $
  The vector $ee_2$ is $90 degree$ further along
  $ T(ee_2) = vec(cos 120 degree, sin 120 degree) = ⟨-1/2, sqrt(3)/2⟩. $
  Glue these together and output $T$ as the matrix
  $ T = mat(sqrt(3)/2, -1/2; 1/2, sqrt(3)/2). #qedhere $
]

#remark(title: [Remark: This is where the rotation matrix comes from])[
  If you redo this question with $30 degree$ replaced by any angle $theta$, you get the answer
  $ T = mat(cos theta, cos(theta+90 degree); sin theta, sin(theta+90 degree)). $
  So this is the matrix that corresponds to rotation.
  However, in the literature you will often see this rewritten as
  $ T = mat(cos theta, -sin theta; sin theta, cos theta) $
  to get rid of the $+90 degree$ offsets.
  That's fine, but I think it kind of hides where the formula for rotation matrix comes from, personally.
]

Another example is the identity function:
#example(title: [Example: The identity matrix deserves its name])[
  Let $I : RR^3 -> RR^3$ denote the 3D identity function, meaning $I(bf(v)) = bf(v)$.
  To encode it, we look at its values at $ee_1$, $ee_2$, $ee_3$:
  $
    I(ee_1) = ee_1 = vec(1,0,0),
    #h(1em)
    I(ee_2) = ee_2 = vec(0,1,0),
    #h(1em)
    I(ee_3) = ee_3 = vec(0,0,1).
  $
  We encode it as a matrix by writing the columns side by side, getting what you expect:
  $ I " encoded as " mat(1,0,0;0,1,0;0,0,1). $
  This gives a more natural reason why the identity matrix
  is the one with $1$'s on the diagonal and $0$'s elsewhere
  (compared to the "well try multiplying by it" you learned in high school).
]

== [TEXT] Matrix multiplication <sec-matrix-mult>

You should already know for example that
$ mat(5,6;7,8) mat(1,2;3,4) = mat(23, 34; 31, 46). $

The goal of this section is to now explain why matrix multiplication
is defined in this funny way.
We will see two results:

- Multiplication of the matrix for $T$ by a column vector $bf(v)$
  corresponds to evaluation $T(bf(v))$.
- Multiplication of the matrices for $S$ and $T$
  gives the matrix for the composed function $S compose T$.#footnote[
  The $compose$ symbol means the function where you apply $T$ first then $S$.
  So for example, if $f(x) = x^2$ and $g(x) = x+5$, then
  $(f compose g)(x) = f(g(x)) = (x+5)^2$.
  We mostly use that circle symbol if we want to refer to $f compose g$ itself without the $x$,
  since it would look really bad if you wrote "$f(g$" or something.
]

=== One matrix

Recall from the example in @sec-lintransf-def that if $T$ was the linear transformation for which
$ T(ee_1) = vec(1,3) " and " T(ee_2) = vec(2,4) $
then $ T( vec(50,70) ) = vec(190, 430). $
We just now also saw that to encode $T$ as a matrix, we have
$ T = mat(1,2;3,4). $

Now, what do you think happens if you compute
$ mat(1,2;3,4) vec(50,70) $
as you were taught in high school?
Surprise: you get
$ mat(1,2;3,4) vec(50,70) = vec(1 dot 50 + 2 dot 70, 3 dot 50 + 4 dot 70) = vec(190, 430). $
This is not just the same answer, it uses the same intermediate calculations.
In other words,
#idea[
  If one multiplies a matrix $M$ by a column vector $bf(v)$,
  this corresponds to applying the linear transformation $T$ encoded by $M$ to $bf(v)$.
]

=== Two matrices

Now, any time we have functions in math, we can _compose_ them.
So let's play the same game with a pair of functions $S$ and $T$,
and think about their composition $S compose T$.
Imagine we got asked the following question:

#sample[
  Let $T : RR^2 -> RR^2$ be a linear transform such that
  $ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4). $
  Then let $S : RR^2 -> RR^2$ be the linear transform such that
  $ S( vec(1,0) ) = vec(5, 7) " and " S( vec(0,1) ) = vec(6, 8). $
  Evaluate $S(T(vec(1, 0)))$ and $S(T(vec(0, 1)))$.
]
#soln[
  $
  S(T(vec(1, 0))) = S(vec(1, 3)) = 1 vec(5,7) + 3 vec(6, 8) = vec(23, 31) \
  S(T(vec(0, 1))) = S(vec(2, 4)) = 2 vec(5,7) + 4 vec(6, 8) = vec(34, 46). #qedhere
  $
]

Now, $S compose T$ is _itself_ a function, so it makes sense to encode $S compose T$ as a matrix
too, using the answer to the previous sample question:
$
  S(T(vec(1, 0))) = vec(23, 31) " and "
  S(T(vec(0, 1))) = vec(34, 46)
  <==>
  S compose T " encoded as " mat(23, 34; 31, 46).
$

The matrix multiplication rule is then rigged to give the same answer
through the same calculation again:
$
  mat(5,6;7,8) mat(1,2;3,4) = mat(23, 34; 31, 46).
$

In other words:
#idea[
  If one multiplies two matrices $M$ and $N$,
  this corresponds to composing the linear transformations that $M$ and $N$ encode.
]

This shows why our definition of matrix as the _encoding_
of a linear function is better than what many of you have seen.
In high school, the recipe for matrix multiplication
is provided as an unnatural definition:
"here is this contrived rule about taking products of columns and rows, trust me bro".
However, for us, the recipe is a _theorem_:
we can _derive_ how to get the encoding of $S compose T$
given the encodings of $S$ and $T$.

#digression[
  As an aside, this should explain why matrix multiplication is associative but not commutative:

  - Because #link("https://w.wiki/BAHh")[function composition is associative],
    so is matrix multiplication.
  - Because function composition is _not_ commutative in general,
    matrix multiplication isn't either.
]

== [TEXT] General discussion, for any basis

Let's go back to modern language,
where we work with finite-dimensional spaces,
and any basis of the spaces (rather than a fixed basis like in the previous section).

Pick a finite-dimensional vector space $V$ with _some_ basis $bf(v)_1$, ..., $bf(v)_m$
and a vector space $W$ with basis $bf(w)_1$, ..., $bf(w)_n$.
Suppose I have a map $T : V -> W$ and I want to tell you what $T$ is.
It would be awfully inconsiderate of me to try and tell you what $T(bf(v))$
is at every point $bf(v)$.
But we saw I only have to tell you what $T(bf(v)_1)$, ..., $T(bf(v)_m)$ are,
because from there you can work out
$T(a_1 bf(v)_1 + dots.c + a_m bf(v)_m)$ for yourself:
$ T(a_1 bf(v)_1 + dots.c + a_m bf(v)_m) = a_1 T(bf(v)_1) + dots.c + a_m T(bf(v)_m). $
Since the $bf(v)_i$ are a basis, that tells you all you need to know about $T$.
#example(title: [Extending linear maps])[
  Let $V = {a x^2 + b x + c | a, b, c in RR}$.
  Then $T(a x^2 + b x + c) = a T(x^2) + b T(x) + c T(1)$.
]

Now I can even be more concrete.
I could tell you what $T(bf(v)_1)$ is, but seeing as I have a basis of $W$,
I can actually just tell you what $T(bf(v)_1)$ is in terms of this basis.
Specifically, there are unique $a_(11), a_(21), ..., a_(n 1) in RR$ such that
$ T(bf(v)_1) = a_(11) bf(w)_1 + a_(21) bf(w)_2 + dots.c + a_(n 1) bf(w)_n. $
So rather than telling you the value of $T(bf(v)_1)$ in some abstract space $W$,
I could just tell you what $a_(11)$, $a_(21)$, ..., $a_(n 1)$ were.
Then I'd repeat this for $T(bf(v)_2)$, $T(bf(v)_3)$, all the way up to $T(bf(v)_m)$,
and that would tell you everything you need to know about $T$.

That's where the matrix $T$ comes from!
It's a concise way of writing down all $m n$ numbers
I need to tell you.

To be explicit, the matrix for $T$ is defined as the array
$
  T &= underbrace(
    mat(
      bar.v, bar.v, , bar.v;
      T(bf(v)_1), T(bf(v)_2), dots.c, T(bf(v)_m);
      bar.v, bar.v, , bar.v
    ),
    m "columns"
  ) lr(}, size: #300%) n "rows" \
  &= mat(
    a_(11), a_(12), dots.c, a_(1 m);
    a_(21), a_(22), dots.c, a_(2 m);
    dots.v, dots.v, dots.down, dots.v;
    a_(n 1), a_(n 2), dots.c, a_(n m)
  ).
$
To drive this point home,
#idea[
  A matrix is the laziest possible way to specify
  a linear map from $V$ to $W$.
]

#example(title: [An example of a matrix])[
  Here is a concrete example in terms of a basis.
  Let $V = RR^3$ with basis $bf(v)_1$, $bf(v)_2$, $bf(v)_3$
  and let $W = RR^2$ with basis $bf(w)_1$, $bf(w)_2$.
  If I have $T : V -> W$
  then uniquely determined by three values, for example:
  $
    T(bf(v)_1) &= 4 bf(w)_1 + 7 bf(w)_2 \
    T(bf(v)_2) &= 2 bf(w)_1 + 3 bf(w)_2 \
    T(bf(v)_3) &= bf(w)_1
  $
  The columns then correspond to $T(bf(v)_1)$, $T(bf(v)_2)$, $T(bf(v)_3)$:
  $ T = mat(4, 2, 1; 7, 3, 0) $
]

#example(title: [An example of a matrix after choosing a basis])[
  We again let $V = {a x^2 + b x + c}$
  be the vector space of polynomials of degree at most $2$.
  We fix the basis $1$, $x$, $x^2$ for it.

  Consider the "evaluation at $3$" map,
  a map $V -> RR$.
  We pick $1$ as the basis element of the RHS;
  then we can write it as a $1 times 3$ matrix
  $ mat(1, 3, 9) $
  with the columns corresponding to $T(1)$, $T(x)$, $T(x^2)$.
]

From here you can actually work out for yourself
what it means to multiply two matrices.
Suppose we have picked a basis for three spaces $U$, $V$, $W$.
Given maps $T : U -> V$ and $S : V -> W$,
we can consider their composition $S compose T$, i.e.
$ U stretch(->)^T V stretch(->)^S W. $
Matrix multiplication is defined exactly so that the matrix $S T$
is the same thing we get from interpreting the composed function $S compose T$ as a matrix,
as we saw last section.

In particular, since function composition is associative,
it follows that matrix multiplication is as well.

This means you can define concepts like the determinant or the trace of a matrix
both in terms of an "intrinsic" map $T : V -> W$
and in terms of the entries of the matrix.
Since the map $T$ itself doesn't refer to any basis,
the abstract definition will imply that the numerical definition
doesn't depend on the choice of a basis.

== [TEXT] Kernels and rank-nullity

#example(title: [Kernels])[
  The *kernel* of a map $T : V -> W$ (written $ker T$) is
  the set of $bf(v) in V$ such that $T(bf(v)) = bf(0)$.
  It is a subspace of $V$, since it's closed under addition and scaling (why?).
]

#todo[Define the image $op("im") T$ alongside the kernel.]

A very common use case is picking a convenient basis for a map $T$.
#thm[Picking a basis for linear maps][
  Let $T : V -> W$ be a map of finite-dimensional vector spaces,
  with $n = dim V$, $m = dim W$.
  Then there exists a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$
  and a basis $bf(w)_1$, ..., $bf(w)_m$ of $W$,
  as well as a nonnegative integer $k$, such that
  $
    T(bf(v)_i) = cases(
      bf(w)_i & "if" i <= k,
      bf(0) & "if" i > k.
    )
  $
  Moreover $dim ker T = n - k$ and $dim op("im") T = k$.
] <thm-linear-map-basis>
#proof[Sketch of proof][
  You might like to try this one yourself before reading on:
  it's a repeated application of @thm-basis-completion.

  Let $ker T$ have dimension $n - k$.
  We can pick $bf(v)_(k+1)$, ..., $bf(v)_n$ a basis of $ker T$.
  Then extend it to a basis $bf(v)_1$, ..., $bf(v)_n$ of $V$.
  The map $T$ is injective over the span of $bf(v)_1$, ..., $bf(v)_k$
  (since only $bf(0)$ is in the kernel) so its images in $W$ are linearly independent.
  Setting $bf(w)_i = T(bf(v)_i)$ for each $i$,
  we get some linearly independent set in $W$.
  Then extend it again to a basis of $W$.
]

This theorem is super important,
not only because of applications but also
because it will give you the right picture in your head
of how a linear map is supposed to look.
I'll even draw a cartoon of it to make sure you remember:

#figure(
  image("../figures/linmap-basis.svg", width: auto),
  caption: [The picture of a linear map $T : V -> W$ in a convenient basis.],
) <fig-linmap-basis>

In particular, for $T : V -> W$,
one can write $V = ker T plus.o V'$,
so that $T$ annihilates its kernel while sending $V'$
to an isomorphic copy in $W$.

A corollary of this (which you should have expected anyways)
is the so called rank-nullity theorem.
#thm[Rank-nullity theorem][
  Let $V$ and $W$ be finite-dimensional vector spaces.
  If $T : V -> W$, then
  $ dim V = dim ker T + dim op("im") T. $
] <thm-rank-nullity>
#exer[
  Conclude the rank-nullity theorem from @thm-linear-map-basis.
]

== [SIDENOTE] A cute application: Lagrange interpolation

Here's a cute application#footnote[Source: Communicated to me
by Joe Harris at the first Harvard-MIT Undergraduate Math Symposium.]
of linear algebra to a theorem from high school.
#thm[Lagrange interpolation][
  Let $x_1$, ..., $x_(n+1)$ be distinct real numbers
  and $y_1$, ..., $y_(n+1)$ any real numbers.
  Then there exists a _unique_
  polynomial $P$ of degree at most $n$
  such that $ P(x_i) = y_i $ for every $i$.
]
When $n = 1$ for example, this loosely
says there is a unique line joining two points.
#proof[
  The idea is to consider the vector space $V$
  of polynomials with degree at most $n$,
  as well as the vector space $W = RR^(n+1)$.
  #exer[
    Check that $dim V = n + 1 = dim W$.
    This is easiest to do if you pick a basis for $V$,
    but you can then immediately forget about the basis
    once you finish this exercise.
  ]
  Then consider the linear map $T : V -> W$ given by
  $ P |-> ⟨P(x_1), ..., P(x_(n+1))⟩. $
  This is indeed a linear map because,
  well, $T(P + Q) = T(P) + T(Q)$ and $T(c P) = c T(P)$.
  It also happens to be injective: if $P in ker T$,
  then $P(x_1) = dots.c = P(x_(n+1)) = 0$,
  but $deg P <= n$ and so $P$ can only be the zero polynomial.

  So $T$ is an injective map between vector spaces of the same dimension.
  Thus it is actually a bijection by @prob-equal-dimension, which is exactly what we wanted.
]

== [SIDENOTE] Pedagogical digression: Arrays of numbers are evil <sec-basis-evil>

(This whole section is Evan yapping about how to _teach_ linear algebra,
so it can be safely skipped.)

As I'll stress repeatedly, a matrix represents a
_linear map between two vector spaces_.
Writing it in the form of an $m times n$ matrix
is merely a very convenient way to see the map concretely.
But it obfuscates the fact that this map is,
well, a map, not an array of numbers.

If you took high school precalculus, you'll see everything done in terms of matrices.
To any typical high school student, a matrix is an array of numbers.
No one is sure what exactly these numbers represent,
but they're told how to magically multiply these arrays to get more arrays.
They're told that the matrix
$ mat(1, 0, dots.c, 0; 0, 1, dots.c, 0; dots.v, dots.v, dots.down, dots.v; 0, 0, dots.c, 1) $
is an "identity matrix", because when you multiply
by another matrix it doesn't change.
Then they're told that the determinant is some magical combination of these
numbers formed by this weird multiplication rule.
No one knows what this determinant does,
other than the fact that $det(A B) = det A det B$,
and something about areas and row operations and Cramer's rule.

Then you go into linear algebra in college, and you do more magic
with these arrays of numbers.
You're told that two matrices $T_1$ and $T_2$ are similar if
$ T_2 = S T_1 S^(-1) $ for some invertible matrix $S$.
You're told that the trace of a matrix $op("Tr") T$ is the sum of the diagonal entries.
Somehow this doesn't change if you look at a similar matrix,
but you're not sure why.
Then you define the characteristic polynomial as
$ p_T (X) = det(X I - T). $
Somehow this also doesn't change if you take a similar matrix,
but now you really don't know why.
And then you have the Cayley-Hamilton theorem in all its black magic:
$p_T (T)$ is the zero map. Out of curiosity you Google the proof,
and you find some ad-hoc procedure which still leaves you
with no idea why it's true.

This is terrible. What's so special about $T_2 = S T_1 S^(-1)$?
Only if you know that the matrices are linear maps does this make sense:
$T_2$ is just $T_1$ rewritten with a different choice of basis.

I really want to push the opposite view.
Linear algebra is the study of _linear maps_,
but it is taught as the study of _arrays of numbers_,
and no one knows what these numbers mean.
And for a good reason: the numbers are meaningless.
They are a highly convenient way of encoding the matrix,
but they are not the main objects of study,
any more than the dates of events are the main objects of study in history.

The other huge downside is that people get the impression
that the only vector space in existence is $RR^n$.
As explained in the remark in @sec-linmap-def,
while you _can_ work this way if you're a soulless robot,
it's very unnatural for humans to do so.

When I took Math 55a as a freshman at Harvard,
I got the exact opposite treatment:
we did all of linear algebra without writing down a single matrix.
During all this time I was quite confused.
What's wrong with a basis?
I didn't appreciate until later that this approach was the
morally correct way to treat the subject: it made it clear what was happening.

#todo[The Napkin paragraph here about striking a balance between the two approaches
  needs to be rewritten for these notes.]

== [EXER] Exercises

General hint:
@thm-linear-map-basis will be your best friend
for many of these problems.

#prob[
  Let $T : RR^2 -> RR^2$ be the linear map that rotates each vector in $RR^2$
  by $30 degree$ counterclockwise about the origin,
  then reflects around the line $y = x$.
  Write $T$ as a $2 times 2$ matrix.
] <exer-matrix-rotrefl>

#prob[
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
] <prob-injective-table>

#prob[Equal dimension vector spaces are usually isomorphisms][
  Let $V$ and $W$ be finite-dimensional vector
  spaces with $dim V = dim W$.
  Prove that for a map $T : V -> W$,
  the following are equivalent:
  - $T$ is injective,
  - $T$ is surjective,
  - $T$ is bijective.
] <prob-equal-dimension>

#prob[Multiplication by $sqrt(5)$][
  Let $V = QQ[sqrt(5)] = {a + b sqrt(5)}$
  be a two-dimensional $QQ$-vector space,
  and fix the basis ${1, sqrt(5)}$ for it.
  Write down the $2 times 2$ matrix with rational coefficients
  that corresponds to multiplication by $sqrt(5)$.
]

#prob[Putnam 2003][
  Do there exist polynomials $a(x)$, $b(x)$, $c(y)$, $d(y)$ such that
  $ 1 + x y + (x y)^2 = a(x) c(y) + b(x) d(y) $
  holds identically?
]

#prob[TSTST 2014][
  Let $P(x)$ and $Q(x)$ be arbitrary polynomials with real coefficients,
  and let $d$ be the degree of $P(x)$.
  Assume that $P(x)$ is not the zero polynomial.
  Prove that there exist polynomials $A(x)$ and $B(x)$ such that
  #set enum(numbering: "(i)")
  + Both $A$ and $B$ have degree at most $d/2$,
  + At most one of $A$ and $B$ is the zero polynomial,
  + $P$ divides $A + Q dot B$.
]

#prob[Idempotents are projection maps][
  Let $P : V -> V$ be a linear map,
  where $V$ is a vector space
  (not necessarily finite-dimensional).
  Suppose $P$ is *idempotent*,
  meaning $P(P(bf(v))) = P(bf(v))$ for each $bf(v) in V$,
  or equivalently $P$ is the identity on its image.
  Prove that $ V = ker P plus.o op("im") P. $
  Thus we can think of $P$ as _projection_
  onto the subspace $op("im") P$.
] <prob-idempotent>
