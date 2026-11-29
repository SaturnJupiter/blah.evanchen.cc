#import "@local/evan:1.0.0":*

= Jordan form

/*

#danger[
  *THIS CHAPTER HAS NOT BEEN WRITTEN YET.*
  For now, this is just a dump of loosely corresponding content from Napkin/LAMV.
]

== The Jordan form

So that you know exactly where I'm going,
here's the main theorem.
#defn[Jordan block][
  A *Jordan block* is an $n times n$ matrix of the following shape:
  $
    mat(
      lambda, 1, 0, 0, dots.c, 0, 0;
      0, lambda, 1, 0, dots.c, 0, 0;
      0, 0, lambda, 1, dots.c, 0, 0;
      0, 0, 0, lambda, dots.c, 0, 0;
      dots.v, dots.v, dots.v, dots.v, dots.down, dots.v, dots.v;
      0, 0, 0, 0, dots.c, lambda, 1;
      0, 0, 0, 0, dots.c, 0, lambda
    ).
  $
  In other words, it has $lambda$ on the diagonal,
  and $1$ above it.
  We allow $n = 1$,
  so $mat(lambda)$ is a Jordan block.
]

#thm[Jordan canonical form][
  Let $T : V -> V$ be a linear map
  of finite-dimensional $CC$-vector spaces.
  Then we can choose a basis of $V$
  such that the matrix $T$ is "block-diagonal"
  with each block being a Jordan block.

  Such a matrix is said to be in *Jordan form*.
  This form is unique up to rearranging the order of the blocks.
] <thm-jordan>
As an example, this means the matrix should look something like:
$
  mat(
    lambda_1, 1;
    0, lambda_1;
    , , lambda_2;
    , , , lambda_3, 1, 0;
    , , , 0, lambda_3, 1;
    , , , 0, 0, lambda_3;
    , , , , , , dots.down;
    , , , , , , , lambda_m, 1;
    , , , , , , , 0, lambda_m
  )
$
#exer[
  Check that diagonal matrices are the special case
  when each block is $1 times 1$.
]

What does this mean?
Basically, it means _our dream is almost true_.
What happens is that $V$ can get broken down as a direct sum
$ V = J_1 plus.o J_2 plus.o dots.c plus.o J_m $
and $T$ acts on each of these subspaces independently.
These subspaces correspond to the blocks in the matrix above.
In the simplest case, $dim J_i = 1$,
so $J_i$ has a basis element $bf(v)$
for which $T(bf(v)) = lambda_i bf(v)$;
in other words, we just have a simple eigenvalue.
But on occasion, the situation is not quite so simple,
and we have a block of size greater than $1$;
this leads to $1$'s just above the diagonals.

I'll explain later how to interpret the $1$'s,
when I make up the word _descending staircase_.
For now, you should note that even if $dim J_i >= 2$,
we still have a basis element
which is an eigenvector with eigenvalue $lambda_i$.

#example(title: [A concrete example of Jordan form])[
  Let $T : CC^6 -> CC^6$ and suppose $T$ is given by the matrix
  $
    T = mat(
      5, 0, 0, 0, 0, 0;
      0, 2, 1, 0, 0, 0;
      0, 0, 2, 0, 0, 0;
      0, 0, 0, 7, 0, 0;
      0, 0, 0, 0, 3, 0;
      0, 0, 0, 0, 0, 3
    ).
  $
  Reading the matrix, we can compute all the eigenvectors and eigenvalues:
  for any constants $a, b in CC$ we have
  $
    T(a dot ee_1) &= 5a dot ee_1 \
    T(a dot ee_2) &= 2a dot ee_2 \
    T(a dot ee_4) &= 7a dot ee_4 \
    T(a dot ee_5 + b dot ee_6) &= 3 [a dot ee_5 + b dot ee_6].
  $
  The element $ee_3$ on the other hand,
  is not an eigenvector since $T(ee_3) = ee_2 + 2 ee_3$.
]

== Nilpotent maps

Bear with me for a moment. First, define:
#defn[Nilpotent map][
  A map $T : V -> V$ is *nilpotent* if $T^m$ is the zero map for some integer $m$.
  (Here $T^m$ means "$T$ applied $m$ times".)
]
What's an example of a nilpotent map?
#example(title: [The "descending staircase"])[
  Let $V = RR^3$ have basis $ee_1$, $ee_2$, $ee_3$.
  Then the map $T$ which sends
  $ ee_3 |-> ee_2 |-> ee_1 |-> bf(0) $
  is nilpotent, since $T(ee_1) = T^2(ee_2) = T^3(ee_3) = bf(0)$,
  and hence $T^3(bf(v)) = bf(0)$ for all $bf(v) in V$.
]
The $3 times 3$ descending staircase has matrix representation
$ T = mat(0, 1, 0; 0, 0, 1; 0, 0, 0). $
You'll notice this is a Jordan block.
#exer[
  Show that the descending staircase above
  has $0$ as its only eigenvalue.
]

That's a pretty nice example.
As another example, we can have multiple such staircases.
#example(title: [Double staircase])[
  Let $V = RR^5$ have basis $ee_1$, $ee_2$, $ee_3$, $ee_4$, $ee_5$.
  Then the map
  $ ee_3 |-> ee_2 |-> ee_1 |-> bf(0) "and" ee_5 |-> ee_4 |-> bf(0) $
  is nilpotent.
]
Picture, with some zeros omitted for emphasis:
$
  T = mat(
    0, 1, 0, , ;
    0, 0, 1, , ;
    0, 0, 0, , ;
    , , , 0, 1;
    , , , 0, 0
  )
$
You can see this isn't really that different
from the previous example;
it's just the same idea repeated multiple times.
And in fact we now claim that _all_
nilpotent maps have essentially that form.
#thm[Nilpotent Jordan][
  Let $V$ be a finite-dimensional $CC$-vector space.
  Let $T : V -> V$ be a nilpotent map.
  Then we can write $V = plus.o.big_(i=1)^m V_i$
  where each $V_i$ has a basis of the form
  $bf(v)_i$, $T(bf(v)_i)$, ..., $T^(dim V_i - 1)(bf(v)_i)$
  for some $bf(v)_i in V_i$, and such that $T^(dim V_i)(bf(v)_i) = bf(0)$.
] <thm-nilpotent-jordan>
Hence:
#idea[
  Every nilpotent map can be viewed as independent staircases.
]
Each chain $bf(v)_i$, $T(bf(v)_i)$, $T(T(bf(v)_i))$, ... is just one staircase.
The proof is given later, but first let me point out where this is going.

Here's the punch line.
Let's take the double staircase again.
Expressing it as a matrix gives, say
$
  S = mat(
    0, 1, 0, , ;
    0, 0, 1, , ;
    0, 0, 0, , ;
    , , , 0, 1;
    , , , 0, 0
  ).
$
Then we can compute
$
  S + lambda op("id") = mat(
    lambda, 1, 0, , ;
    0, lambda, 1, , ;
    0, 0, lambda, , ;
    , , , lambda, 1;
    , , , 0, lambda
  ).
$
It's a bunch of $lambda$ Jordan blocks!
This gives us a plan to proceed: we need to break $V$ into
a bunch of subspaces such that $T - lambda op("id")$ is nilpotent over each subspace.
Then Nilpotent Jordan will finish the job.

== Reducing to the nilpotent case

#defn[Invariant subspace][
  Let $T : V -> V$. A subspace $W subset.eq V$
  is called $T$-*invariant*
  if $T(bf(w)) in W$ for any $bf(w) in W$.
  In this way, $T$ can be thought of as a map $W -> W$.
]
In this way, the Jordan form is a decomposition of $V$ into invariant subspaces.

Now I'm going to be cheap, and define:
#defn[Indecomposable map][
  A map $T : V -> V$ is called *indecomposable*
  if it's impossible to write $V = W_1 plus.o W_2$
  where both $W_1$ and $W_2$ are nontrivial $T$-invariant spaces.
]
Picture of a _decomposable_ map:
$ mat(W_1, 0; 0, W_2) $
#todo[Napkin draws this as a $5 times 5$ matrix with a $2 times 2$ block and $3 times 3$ block.]

As you might expect, we can break a space apart into "indecomposable" parts.
#propn[Invariant subspace decomposition][
  Let $V$ be a finite-dimensional vector space.
  Given any map $T : V -> V$, we can write
  $ V = V_1 plus.o V_2 plus.o dots.c plus.o V_m $
  where each $V_i$ is $T$-invariant,
  and for any $i$ the map $T : V_i -> V_i$ is indecomposable.
]
#proof[
  Same as the proof that every integer is the product of primes.
  If $V$ is not decomposable, we are done.
  Otherwise, by definition write $V = W_1 plus.o W_2$
  and then repeat on each of $W_1$ and $W_2$.
]

We will also need the following lemma.
#lem[][
  Let $V$ be a finite dimensional vector space.
  Let $T : V -> V$ be a linear map,
  and let $T^n : V -> V$ denote $T$ applied $n$ times.
  Then there exists an integer $N$ such that
  $ V = ker T^N plus.o op("im") T^N. $
] <lem-endomorphism-eventual>
#proof[
  Consider
  $
    {bf(0)} subset.eq ker T subset.eq ker T^2 subset.eq ker T^3 subset.eq dots.c
    "  and  "
    V supset.eq op("im") T supset.eq op("im") T^2 supset.eq op("im") T^3 supset.eq dots.c.
  $
  For dimension reasons, these subspaces must eventually stabilize:
  for some large integer $N$,
  $ker T^N = ker T^(N+1) = dots.c$
  and $op("im") T^N = op("im") T^(N+1) = op("im") T^(N+2) = dots.c$.
  When this happens, $ker T^N inter op("im") T^N = {bf(0)}$,
  since $T^N$ is an automorphism of $op("im") T^N$.
  On the other hand, by rank-nullity we also have
  $dim ker T^N + dim op("im") T^N = dim V$.
  Thus for dimension reasons, $V = ker T^N plus.o op("im") T^N$.
]

Incredibly, with just that we're almost done!
Consider a decomposition as above,
so that $T : V_1 -> V_1$ is an indecomposable map.
Then $T$ has an eigenvalue $lambda_1$, so let $S = T - lambda_1 op("id")$; hence $ker S != {bf(0)}$.
#exer[
  Show that $V_1$ is also $S$-invariant, so we can consider $S : V_1 -> V_1$.
]
By @lem-endomorphism-eventual, we have
$ V_1 = ker S^N plus.o op("im") S^N $
for some $N$.
But we assumed $T$ was indecomposable,
so this can only happen if $op("im") S^N = {bf(0)}$ and $ker S^N = V_1$
(since $ker S^N$ contains our eigenvector).
Hence $S$ is nilpotent, so it's a collection of staircases.
In fact, since $T$ is indecomposable, there is only one staircase.
Hence $V_1$ is a Jordan block, as desired.

== $star.filled$ Proof of nilpotent Jordan

The proof is just induction on $dim V$.
Assume $dim V >= 1$, and let $W = op("im") T$ be the image of $V$.
Since $T$ is nilpotent, we must have $W subset.neq V$.
Moreover, if $W = {bf(0)}$ (i.e. $T$ is the zero map) then we're already done.
So assume ${bf(0)} subset.neq W subset.neq V$.

By the inductive hypothesis, we can select a good basis of $W$:
$
  cal(B)' =
  {
    & T(bf(v)_1), T(T(bf(v)_1)), T(T(T(bf(v)_1))), ... \
    & T(bf(v)_2), T(T(bf(v)_2)), T(T(T(bf(v)_2))), ... \
    & ..., \
    & T(bf(v)_ell), T(T(bf(v)_ell)), T(T(T(bf(v)_ell))), ... }
$
for some $T(bf(v)_i) in W$ (here we have taken advantage of the fact that each element of $W$
is itself of the form $T(bf(v))$ for some $bf(v)$).

Also, note that there are exactly $ell$ elements of $cal(B)'$ which are in $ker T$
(namely the last element of each of the $ell$ staircases).
We can thus complete it to a basis $bf(v)_(ell+1)$, ..., $bf(v)_m$ (where $m = dim ker T$).
(In other words, the last element of each staircase plus the $m - ell$ new ones are a basis for $ker T$.)

Now consider
$
  cal(B) =
  {
    & bf(v)_1, T(bf(v)_1), T(T(bf(v)_1)), T(T(T(bf(v)_1))), ... \
    & bf(v)_2, T(bf(v)_2), T(T(bf(v)_2)), T(T(T(bf(v)_2))), ... \
    & ..., \
    & bf(v)_ell, T(bf(v)_ell), T(T(bf(v)_ell)), T(T(T(bf(v)_ell))), ... \
    & bf(v)_(ell+1), bf(v)_(ell+2), ..., bf(v)_m }.
$
#exer[
  Check that there are exactly $ell + dim W + (dim ker T - ell) = dim V$ elements.
]
#exer[
  Show that all the elements are linearly independent.
  (Assume for contradiction there is some linear dependence,
  then take $T$ of both sides.)
]
Hence $cal(B)$ is a basis of the desired form.

== Algebraic and geometric multiplicity <sec-multiplicity>

This is some convenient notation:
let's consider the matrix in Jordan form
$
  T =
  mat(
    7, 1;
    0, 7;
    , , 9;
    , , , 7, 1, 0;
    , , , 0, 7, 1;
    , , , 0, 0, 7
  ).
$
We focus on the eigenvalue $7$,
which appears multiple times, so it is certainly "repeated".
However, there are two different senses in which you could say it is repeated.
- _Algebraic_: You could say it is repeated five times,
  because it appears five times on the diagonal.
- _Geometric_: You could say it really only appears two times:
  because there are only two eigen#emph[vectors]
  with eigenvalue $7$, namely $ee_1$ and $ee_4$.

  Indeed, the vector $ee_2$ for example has $T(ee_2) = 7 ee_2 + ee_1$,
  so it's not really an eigenvector!
  If you apply $T - 7 op("id")$ to $ee_2$ twice though,
  you do get zero.
#exer[
  In this example,
  how many times do you need to apply $T - 7 op("id")$ to $ee_6$ to get zero?
]
Both these notions are valid,
so we will name both.
To preserve generality,
we first state the "intrinsic" definition.
#defn[Geometric and algebraic multiplicity][
  Let $T : V -> V$ be a linear map and $lambda$ a scalar.
  - The *geometric multiplicity*
    of $lambda$ is the dimension $dim V_lambda$
    of the $lambda$-eigenspace.
  - Define the *generalized eigenspace*
    $V^lambda$ to be the subspace of $V$
    for which $(T - lambda op("id"))^n (bf(v)) = bf(0)$ for some $n >= 1$.
    The *algebraic multiplicity* of $lambda$ is the
    dimension $dim V^lambda$.
  (Silly edge case: we allow "multiplicity zero"
  if $lambda$ is not an eigenvalue at all.)
]
However in practice you should just count the Jordan blocks.
#example(title: [An example of eigenspaces via Jordan form])[
  Retain the matrix $T$ mentioned earlier and let $lambda = 7$.
  - The eigenspace $V_lambda$ has basis $ee_1$ and $ee_4$,
    so the geometric multiplicity is $2$.
  - The generalized eigenspace $V^lambda$ has basis $ee_1$, $ee_2$,
    $ee_4$, $ee_5$, $ee_6$ so the algebraic multiplicity is $5$.
]

To be completely explicit, here is how you think of these in practice:
#propn[Geometric and algebraic multiplicity vs Jordan blocks][
  Assume $T : V -> V$ is a linear map
  of finite-dimensional vector spaces,
  written in Jordan form.
  Let $lambda$ be a scalar.
  Then
  - The geometric multiplicity of $lambda$ is the number
    of Jordan blocks with eigenvalue $lambda$;
    the eigenspace has one basis element per Jordan block.
  - The algebraic multiplicity of $lambda$ is the
    sum of the dimensions of the Jordan blocks
    with eigenvalue $lambda$;
    the eigenspace is the direct sum of the subspaces
    corresponding to those blocks.
]
#proof[
  The definition of multiplicity above was essentially chosen
  to be a basis-free rephrasing of this proposition.
]

#exer[
  Show that the geometric multiplicity
  is always less than or equal to the algebraic multiplicity.
]

This actually gives us a tentative definition:
- The trace is the sum of the eigenvalues,
  counted with algebraic multiplicity.
- The determinant is the product of the eigenvalues,
  counted with algebraic multiplicity.
This definition is okay,
but it has the disadvantage of requiring us
to work with $CC$-vector spaces.
It is also not the definition that is easiest
to work with computationally.

#todo[Napkin says "the next two chapters will give us a better definition" here;
  the determinant chapter now comes before this one, and trace isn't covered yet.]

== Characteristic polynomials, and Cayley-Hamilton

Let's connect with the theory of determinants.
Take a map $T : V -> V$, where $V$ is an $n$-dimensional
$CC$-vector space,
and suppose its eigenvalues
are $lambda_1$, $lambda_2$, ..., $lambda_n$ (with repetition).
Then the *characteristic polynomial* is given by
$ p_T (X) = (X - lambda_1)(X - lambda_2) dots.c (X - lambda_n). $
Note that if we've written $T$ in Jordan form, that is,
$
  T = mat(
    lambda_1, ast, 0, dots.c, 0;
    0, lambda_2, ast, dots.c, 0;
    0, 0, lambda_3, dots.c, 0;
    dots.v, dots.v, dots.v, dots.down, dots.v;
    0, 0, 0, dots.c, lambda_n
  )
$
(here each $ast$ is either $0$ or $1$),
then we can hack together the definition
$
  p_T (X) :=
  det(X dot op("id")_n - T)
  = det mat(
    X - lambda_1, ast, 0, dots.c, 0;
    0, X - lambda_2, ast, dots.c, 0;
    0, 0, X - lambda_3, dots.c, 0;
    dots.v, dots.v, dots.v, dots.down, dots.v;
    0, 0, 0, dots.c, X - lambda_n
  ).
$
The latter definition is what you'll see in most
linear algebra books because it lets you define the characteristic polynomial
without mentioning the word "eigenvalue"
(i.e. entirely in terms of arrays of numbers).
I'll admit it does have the merit that it means that given any matrix,
it's easy to compute the characteristic polynomial and hence
compute the eigenvalues;
but I still think the definition should be done in terms of
eigenvalues to begin with.
For instance the determinant definition obscures the following theorem,
which is actually a complete triviality.
#thm[Cayley-Hamilton][
  Let $T : V -> V$ be a map of finite-dimensional
  $CC$-vector spaces.
  Then the map $p_T (T)$ is the zero map.
] <thm-cayley-hamilton>
Here, by $p_T (T)$ we mean that if
$ p_T (X) = X^n + c_(n-1) X^(n-1) + dots.c + c_0 $
then $ p_T (T) = T^n + c_(n-1) T^(n-1) + dots.c + c_1 T + c_0 I $
is the zero map,
where $T^k$ denotes $T$ applied $k$ times.
We saw this concept already when we proved
that $T$ had at least one nonzero eigenvector.

#example(title: [Example of Cayley-Hamilton using determinant definition])[
  Suppose $T = mat(1, 2; 3, 4)$.
  Using the determinant definition of characteristic polynomial,
  we find that $p_T (X) = (X - 1)(X - 4) - (-2)(-3) = X^2 - 5X - 2$.
  Indeed, you can verify that
  $
    T^2 - 5T - 2
    = mat(7, 10; 15, 22)
    - 5 dot mat(1, 2; 3, 4)
    - 2 dot mat(1, 0; 0, 1)
    = mat(0, 0; 0, 0).
  $
]
If you define $p_T$ without the word eigenvalue,
and adopt the evil view that matrices are arrays of numbers,
then this looks like a complete miracle.
(Indeed, just look at the terrible proofs on Wikipedia.)

But if you use the abstract viewpoint of $T$ as a linear map,
then the theorem is almost obvious:
#proof[Proof of Cayley-Hamilton][
  Suppose we write $V$ in Jordan normal form as
  $ V = J_1 plus.o dots.c plus.o J_m $
  where $J_i$ has eigenvalue $lambda_i$ and dimension $d_i$.
  By definition,
  $ p_T (T) = (T - lambda_1)^(d_1) (T - lambda_2)^(d_2)
    dots.c (T - lambda_m)^(d_m). $
  By definition, $(T - lambda_1)^(d_1)$ is the zero map on $J_1$.
  So $p_T (T)$ is zero on $J_1$.
  Similarly it's zero on each of the other $J_i$'s --- end of story.
]
#rmk[
  The Cayley-Hamilton theorem holds for real vector spaces too,
  because any real matrix can be regarded
  as a matrix with complex coefficients.
]

== Exercises

#prob[
  Suppose $T : CC^2 -> CC^2$
  is a linear map of $CC$-vector spaces such that $T^(2011) = op("id")$.
  Must $T$ be diagonalizable?
]

#prob[Writing a polynomial backwards][
  Define the complex vector space $V$
  of polynomials with degree at most $2$,
  say $V = {a x^2 + b x + c | a, b, c in CC}$.
  Define $T : V -> V$ by
  $ T(a x^2 + b x + c) = c x^2 + b x + a. $
  Determine the eigenspaces of $T$.
]

#prob[Differentiation of polynomials][
  Let $V = RR[x]$ be the infinite-dimensional real vector space of
  all polynomials with real coefficients.
  Note that $dif / (dif x) : V -> V$ is a linear map
  (for example it sends $x^3$ to $3x^2$).
  Which real numbers are eigenvalues of this map?
]

#prob[Differentiation of functions][
  Let $V$ be the infinite-dimensional real vector space of all
  infinitely differentiable functions $RR -> RR$.
  Note that $dif / (dif x) : V -> V$ is a linear map
  (for example it sends $cos x$ to $-sin x$).
  Which real numbers are eigenvalues of this map?
]

#prob[Determinant is product of eigenvalues][
  Let $V$ be an $n$-dimensional $CC$-vector space.
  Let $T : V -> V$ be a linear map with
  eigenvalues $lambda_1$, $lambda_2$, ..., $lambda_n$
  (counted with algebraic multiplicity).
  Show that $det T = lambda_1 dots.c lambda_n$.
]

#prob[Sum of algebraic multiplicities][
  Given a $2018$-dimensional complex vector space $V$
  and a map $T : V -> V$,
  what is the sum of the algebraic multiplicities
  of all eigenvalues of $T$?
]

#prob[The word "diagonalizable"][
  A linear map $T : V -> V$ (where $dim V$ is finite)
  is said to be *diagonalizable*
  if it has a basis $bf(v)_1$, ..., $bf(v)_n$
  such that each $bf(v)_i$ is an eigenvector.
  #set enum(numbering: "(a)")
  + Explain the name "diagonalizable".
  + Suppose $V$ is a $CC$-vector space.
    Then show that $T$ is diagonalizable if and only if
    for any $lambda$, the geometric multiplicity of $lambda$
    equals the algebraic multiplicity of $lambda$.
]


*/
