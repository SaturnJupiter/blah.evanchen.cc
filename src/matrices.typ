#import "@local/evan:1.0.0":*

= Matrices <ch-matrix>

Linear maps generally have a lot of information in them.
It's customary to use a *matrix*, an array of numbers, to encode a linear map.
This chapter describes how to do so.

For concreteness, we first do the case of maps from $RR^n$ to $RR^m$.
The general case is similar and covered later.

== Matrix encoding for $RR^n -> RR^m$

A _matrix_ is a way of _encoding_ the _outputs_ of $T$ as follows:

#defn[Matrix encoding for $T : RR^n -> RR^m$][
  Suppose we have a linear map $T : RR^n -> RR^m$.
  The matrix encoding for $T$ is the array obtained by
  by *writing the outputs* of $T(bf(e)_1)$, ..., $T(bf(e)_n)$ as a list of *column vectors*.
  That is:

  1. Compute $T(bf(e)_1)$ through $T(bf(e)_n)$ and write them as column vectors.
  2. Glue them together to get an $m times n$ array of numbers, which we call a "matrix".
]

#rmk[
  Whenever we say "$m times n$ matrix", the understanding is $m$ rows and $n$ columns.
]

For example, if you had $T : RR^2 -> RR^2$ with
$ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4)
  <==> T " encoded as " mat(1,2;3,4). $
For brevity, we will usually just write $T = mat(1,2;3,4)$, it's shorter,
even though it's slightly an abuse of notation..

#example(title: [Example: Projection onto $x$-axis])[
  Let $T : RR^2 -> RR^2$ be projection onto the $x$-axis.
  Since $ T(vec(1,0)) = vec(1,0) #h(2em) T(vec(0,1)) = vec(0,0) $
  the corresponding matrix is $ T = mat(1,0;0,0). $
]

#example(title: [Example: Reflection around $y=x$])[
  Let $T : RR^2 -> RR^2$ be reflection around the line $y = x$.
  Since $ T(vec(1,0)) = vec(0,1) #h(2em) T(vec(0,1)) = vec(1,0) $
  we can glue these to get $ T = mat(0,1;1,0). $
]

#example(title: [Example: Rotation matrix by $30 degree$])[
  Let $T : RR^2 -> RR^2$ be counterclockwise rotation around the origin by $30 degree$,
  as in @fig-rotate-30.
  By looking at the unit circle, we see that
  $ T(bf(e)_1) = vec(cos 30 degree, sin 30 degree) = vec(sqrt(3) slash 2, 1 slash 2). $
  The vector $bf(e)_2$ is $90 degree$ further along
  $ T(bf(e)_2) = vec(cos 120 degree, sin 120 degree) = vec(-1 slash 2, sqrt(3) slash 2). $
  Glue these together and output $T$ as the matrix
  $ T = mat(sqrt(3)/2, -1/2; 1/2, sqrt(3)/2). $
]
#figure(
  image("/figures/matrix-rot.svg", width: auto),
  caption: [Rotation by $30$ degrees.],
) <fig-rotate-30>

#example(title: [Example: Rotation matrix by $theta$])[
  More generally, if we replace $30 degree$ replaced by any angle $theta$, we have
  $ T = mat(cos theta, cos(theta+90 degree); sin theta, sin(theta+90 degree)). $
  So this is the matrix that corresponds to rotation.
  However, in the literature you will often see this rewritten as
  $ T = mat(cos theta, -sin theta; sin theta, cos theta) $
  to get rid of the $+90 degree$ offsets.
  That's fine, but I think it kind of hides where the formula for rotation matrix comes from, personally.
]

#example(title: [Example: The identity matrix deserves its name])[
  Let $id_3 : RR^3 -> RR^3$ denote the 3D identity function, meaning $id_3(bf(v)) = bf(v)$.
  To encode it, we look at its values at $bf(e)_1$, $bf(e)_2$, $bf(e)_3$:
  $
    id_3(bf(e)_1) = bf(e)_1 = vec(1,0,0),
    #h(1em)
    id_3(bf(e)_2) = bf(e)_2 = vec(0,1,0),
    #h(1em)
    id_3(bf(e)_3) = bf(e)_3 = vec(0,0,1).
  $
  We encode it as a matrix by writing the columns side by side, getting what you expect:
  $ id_3 = mat(1,0,0;0,1,0;0,0,1). $
  This gives a more natural reason why the identity matrix
  is the one with $1$'s on the diagonal and $0$'s elsewhere
  (compared to the "well try multiplying by it" you learned in high school).
]

== Shorthand for $T(bf(v))$: multiplying a matrix by a vector

Let's go back to @qn-1234-50-70 again, where we computed:
$ T(bf(e)_1) = vec(1,3) " and " T(bf(e)_2) = vec(2,4)
  ==>  T( vec(50,70) ) = vec(190, 430). $
Again, in general, once we know the value of $T$ on any basis,
we can compute the value of $T$ on any other vector, like $vec(50,70)$ or anything else.
Now, we just learned that $T$ can be encoded as a matrix:
$ T = mat(1,2;3,4). $
We thus compress the notation even further now to hide the letters and parentheses.
This is done by writing the vector directly after the array of numbers, like this:
$ mat(1,2;3,4) vec(50,70) := vec(1 dot 50 + 2 dot 70, 3 dot 50 + 4 dot 70) = vec(190, 430). $
To reiterate this formally:

#defn[The shorthand $M bf(v)$][
  Suppose $T : RR^n -> RR^m$ is a linear map which has been encoded as an $m times n$ matrix $M$,
  and $bf(v)$ is a column vector in $RR^n$.
  Then $M bf(v)$ is shorthand for the output vector $T(bf(v))$, i.e.,
  the result of applying the map $T$ to the vector $bf(v)$.
]

Let's make this concrete by looking at the full notation and the new shorthand for it.

#table(
  columns: (70%, 30%),
  align: left,
  table.header([Full notation], [New shorthand]),
  [
    Let $T : RR^3 -> RR^2$ be defined by
    $ T(bf(e)_1) = vec(1,4), #h(1em)
      T(bf(e)_2) = vec(2,5), #h(1em)
      T(bf(e)_3) = vec(3,6). $
    Also, let $ bf(v) = vec(7,8,9) = 7 bf(e)_1 + 8 bf(e)_2 + 9 bf(e)_3. $
    Compute $T(bf(v))$.
  ],
  [
    Compute $ mat(1,2,3;4,5,6) vec(7,8,9). $
  ]
)

What we've done is hide all the boilerplate,
stripping everything down to just the numbers we need for this calculation.
Let's give you some practice with shorthand.
#exer[
  Show that $ mat(1,2,3;4,5,6) vec(7,8,9) = vec(50,122). $
]
#exer[
  Show that $ mat(11,12;13,14;15,16) vec(100,200) = vec(3500,4100,4700). $
]
#exer[
  Practice working with the shorthand enough
  so that you can do the previous exercise in under 30 seconds.
]

So the shorthand seems like it saves a lot of writing.
However, if you're a beginner, you've got to be careful with it,
because it's too easy to write down illegal expressions without noticing.

For example, suppose
an unsuspecting student writes down the expression $mat(1,2,3;4,5,6) vec(7,8)$.
What would this expression mean?
Well, if we unwind the shorthand, it would have said this:
#quote[
  Let $T : RR^3 -> RR^2$ be defined by
  $T(bf(e)_1) = vec(1,4)$, $T(bf(e)_2) = vec(2,5)$, $T(bf(e)_3) = vec(3,6)$.
  Also, let $bf(v) = vec(7,8)$. Compute $T(bf(v))$.
]
But that doesn't make any sense.
The function $T$ accepts vectors in $RR^3$ as input.
But $vec(7,8)$ is a vector in $RR^2$.
So the student's expression can't be interpreted in a meaningful way.

== Shorthand for $S compose T$: multiplying two matrices

Next suppose we have two linear maps:
$ T : RR^n -> RR^m #h(2em) " and " #h(2em) S : RR^m -> RR^p. $
Then, as in @sec-lin-compose, we ought to be able to compose them.
Here's an example with $m=n=2$ and $p=3$ to show you what I'm talking about.
#ques[
  Let $T : RR^2 -> RR^2$ be a linear transform such that
  $ T( vec(1,0) ) = vec(1, 3) " and " T( vec(0,1) ) = vec(2, 4). $
  Then let $S : RR^2 -> RR^2$ be the linear transform such that
  $ S( vec(1,0) ) = vec(5, 7, 9) " and " S( vec(0,1) ) = vec(6, 8, 10). $
  Evaluate $S(T(vec(1, 0)))$ and $S(T(vec(0, 1)))$.
] <ques-mult-1234-5678>
#soln[
  $
  S(T(vec(1, 0))) = S(vec(1, 3)) = 1 vec(5,7,9) + 3 vec(6, 8, 10) = vec(23, 31, 39) \
  S(T(vec(0, 1))) = S(vec(2, 4)) = 2 vec(5,7,9) + 4 vec(6, 8, 10) = vec(34, 46, 58). #qedhere
  $
]

This of course means we can now compute $S(T(vec(a,b)))$ for any $a$ and $b$.

However, as we saw in @sec-lin-compose, $S compose T$ is itself a linear map;
hence, we can encode it too.
In any case, due to @ques-mult-1234-5678, we know what $S compose T$ is on basis elements:
$
  S(T(vec(1, 0))) = vec(23, 31, 39) " and "
  S(T(vec(0, 1))) = vec(34, 46, 58)
  <==>
  S compose T " encoded as " mat(23, 34; 31, 46; 39, 58).
$

Now the idea is that if we are working with just encodings,
in order to express $S compose T$,
we just write the matrices for $S$ and $T$ next to each other, and call it a day.
Here is the official shorthand rule:

#defn[The shorthand $N M$][
  Suppose that
  - $T : RR^n -> RR^m$ is a linear map, encoded as the matrix $M$;
  - $S : RR^m -> RR^p$ is a linear map, encoded as the matrix $N$.
  Then $N M$ is shorthand for the matrix corresponding to the composed map $S compose T$.
]

This one really needs to be spelled out.
To compare with @ques-mult-1234-5678:

#table(
  columns: (70%, 30%),
  align: left,
  table.header([Full notation], [New shorthand]),
  [
    Let $T : RR^2 -> RR^2$ be defined by
    $ T(bf(e)_1) = vec(1,3), #h(1em) T(bf(e)_2) = vec(2,4). $
    Let $S : RR^2 -> RR^3$ be defined by
    $ S(bf(e)_1) = vec(5,7,9), #h(1em) S(bf(e)_2) = vec(6,8,10). $
    Compute $S(T(bf(e)_1))$ and $S(T(bf(e)_2))$.
  ],
  [
    Compute $ mat(5,6;7,8;9,10) mat(1,2;3,4). $
  ]
)

Let's do some practice.

However, when written this way, you have to be _really_ careful.
The shorthand is so compact it is _very common_ for beginners to accidentally screw it up.
You have to pay attention to the following things:

- The _codomain_ of $T$ must match the _domain_ of $S$ for $S compose T$ to make any sense.
  Translated, this means the number of _columns_ of $S$ must equal the number of _rows_ of $T$.
- The order is a little bit unnatural: in $S compose T$, you apply the map $T$ on the right _first_.
  Accordingly, in the matrix shorthand $N M$, the matrix $M$ is the first to be used.

#todo[warning]

== Matrix multiplication <sec-matrix-mult>

#todo[write out the high school recipe]

== Example: trig addition formula

== Example: matrix powers (reprise)

== All the wrong ways to think about matrix multiplication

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

/*
== General discussion, for any basis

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

*/

== Exercises

#exer[
  Let $T : RR^2 -> RR^2$ be the linear map that rotates each vector in $RR^2$
  by $30 degree$ counterclockwise about the origin,
  then reflects around the line $y = x$.
  Write $T$ as a $2 times 2$ matrix.
] <exer-matrix-rotrefl>

#exer[Multiplication by $sqrt(5)$][
  Let $V = QQ[sqrt(5)] = {a + b sqrt(5)}$
  be a two-dimensional $QQ$-vector space,
  and fix the basis ${1, sqrt(5)}$ for it.
  Write down the $2 times 2$ matrix with rational coefficients
  that corresponds to multiplication by $sqrt(5)$.
]
