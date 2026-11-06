#import "@local/evan:1.0.0":*

= Eigenvectors

#danger[
  *THIS CHAPTER HAS NOT BEEN WRITTEN YET.*
  For now, this is just a dump of loosely corresponding content from Napkin/LAMV.
]

In this chapter, we'll define an eigenvalue and eigenvector.
The first goal of this chapter is that:
#goal[
  Given a $2 times 2$ or $3 times 3$ matrix,
  you should be able to find all the eigenvalues and eigenvectors by hand.
]
After that, we will develop the theory of eigenvalues and eigenvectors,
the so-called "Jordan canonical form".

== [TEXT] The problem of finding eigenvectors

Let's define the relevant term first:

#definition(title: [Definition: Eigenvalue and eigenvector])[
  Suppose $T$ is a matrix or linear transformation, $lambda$ a scalar,
  and $bf(v)$ is a vector such that
  $ T(bf(v)) = lambda bf(v); $
  that is, $T$ sends $bf(v)$ to a multiple of itself.
  Then we call $lambda$ an *eigenvalue* and $bf(v)$ an *eigenvector*.
]

#typesig[
  Eigenvalues $lambda$ are always scalars.
]

#example[
  Let $T = mat(74,52;32,36)$ and consider the vector $bf(v) = vec(2,1)$. Then
  $ T(bf(v)) = mat(74,52;32,36) vec(2,1) = vec(200,100) = 100 vec(2,1) = 100 bf(v). $
  So we would say $bf(v)$ is an eigenvector with eigenvalue $100$.

  Of course, if $bf(v)$ is an eigenvector, so are all its multiples, e.g.
  $ mat(74,52;32,36) vec(20,10) = vec(2000,1000) = 100 vec(20,10) $
  so $vec(20,10)$ is an eigenvector with the same eigenvalue $100$, etc.
]

#remark[
  The stupid solution $bf(v) = bf(0)$ always satisfies the eigenvector equation for any $lambda$,
  so we will pretty much ignore it and focus only on finding nonzero eigenvectors.
]

The goal of this chapter is to show, given
a matrix $T$, how we can find its eigenvectors (besides $bf(0)$).

== [TEXT] How to come up with the recipe for eigenvalues

For this story, our protagonist will be the matrix
$ A = mat(5, -2; 3, 10). $
Phrased another way, the problem of finding eigenvectors is, by definition,
looking for $lambda$, $x$, $y$ such that

$
  A vec(x,y) = lambda vec(x, y)
  <==>
  cases(
    5 x - 2 y = lambda x,
    3 x + 10 y = lambda y
  ).
$

Smart-alecks will say $x=y=0$ always works for every $lambda$.
_Are there other solutions?_

=== Why guessing the eigenvalues is ill-fated

As an example, let's see if there are any eigenvectors $vec(x,y)$ with eigenvalue $100$.
In other words, let's solve

$ mat(5, -2; 3, 10) vec(x, y) = 100 vec(x, y). $

If we solve the system of equations, we get

$
  cases(
    5 x - 2 y = 100 x,
    3 x + 10 y = 100 y
  )
  ==>
  cases(
    -95x - 2y = 0,
    3x - 90y = 0,
  )
  ==> x = y = 0.
$

Well, that's boring. In this system of equations, the only solution is $x = y = 0$.

We can try a different guess: maybe we use $1000$ instead of $100$.
An eigenvector with eigenvalue $1000$ ought to correspond to
$ mat(5, -2; 3, 10) vec(x, y) = 1000 vec(x, y). $

If we solve the system of equations, we get

$
  cases(
    5 x - 2 y = 1000 x,
    3 x + 10 y = 1000 y
  )
  ==>
  cases(
    -995x - 2y = 0,
    3x - 990y = 0,
  )
  ==> x = y = 0
$

which... isn't any better. We still don't get any solutions besides $x = y = 0$.

At this point, you should be remembering something I told you in the preface:
a "random" system of equations and variables usually only has a unique solution.
So if I keep picking numbers out of a hat like $100$, $1000$, etc.,
then I'm unlikely to find anything interesting.
In order to get a system that doesn't just solve to $x=y=0$,
I'm going to need to cherry-pick my number $lambda$.

=== Cherry-picking $lambda$

Let's try to figure out what value of $lambda$ would make the system more interesting.
If we copy what we did above, we see that the general process is:

$
  cases(
    5 x - 2 y = lambda x,
    3 x + 10 y = lambda y
  )
  ==>
  cases(
    (5-lambda)x - 2y = 0,
    3x + (10-lambda)y = 0,
  )
$

We need to cherry-pick $lambda$ to make sure that the system doesn't just
solve to $x = y = 0$ like the examples we tried with $100$ and $1000$.
But we learned how to do this in the last chapter:
in order to get a degenerate system you need to make sure that
$
  0 = detmat(5-lambda, -2; 3, 10-lambda).
$

#todo[The fact used here ("degenerate iff $det = 0$") is only an exercise in the
  determinants chapter right now; it should be stated properly somewhere.]

#remark[
  At this point, you might notice that this is secretly an explanation
  of why $A - lambda I$ keeps showing up on your formula sheet.
  Writing $A bf(v) = lambda bf(v)$
  is the same as $(A - lambda I) bf(v) = 0$, just more opaquely.
]


Expanding the determinant on the left-hand side gives
$
  0 = detmat(5-lambda, -2; 3, 10-lambda)
  = (5-lambda)(10-lambda) + 6 = lambda^2 - 15 lambda + 56 = (lambda - 7)(lambda - 8).
$
Great! So we expect that if we choose either $lambda = 7$ and $lambda = 8$,
then we will get a degenerate system, and we won't just get $x = y = 0$.
Indeed, let's check this:

- When $lambda = 7$, our system is
  $
    cases(
      5 x - 2 y = 7 x,
      3 x + 10 y = 7 y
    )
    ==>
    cases(
      -2x - 2y = 0,
      3x + 3y = 0,
    )
    ==> x = -y.
  $
  So for example, $vec(-13,13)$ and $vec(37,-37)$ will be eigenvectors with eigenvalue $7$:
  $ A vec(-13, 13) = mat(5,-2;3,10) vec(-13, 13) = vec(-91, 91) = 7 vec(-13, 13). $

  On exam, you probably answer
  "the eigenvectors with eigenvalue $7$ are the multiples of $vec(-1,1)$",
  or "the eigenvectors with eigenvalue $7$ are the multiples of $vec(1,-1)$" if you want;
  these are the same thing.
  Or if you want to mess with the grader,
  "the eigenvectors with eigenvalue $7$ are the multiples of $vec(100,-100)$" is fine too.

- When $lambda = 8$, our system is
  $
    cases(
      5 x - 2 y = 8 x,
      3 x + 10 y = 8 y
    )
    ==>
    cases(
      -3x - 2y = 0,
      3x + 2y = 0,
    )
    ==> x = -2/3 y.
  $
  So for example, $vec(-20, 30)$ is an eigenvector with eigenvalue $8$:
  $ A vec(-20, 30) = mat(5,-2;3,10) vec(-20, 30) = vec(-160, 240) = 8vec(-20, 30). $

  On exam, you should answer
  "the eigenvectors with eigenvalue $8$ are the multiples of $vec(-2,3)$".
  Or you can say
  "the eigenvectors with eigenvalue $8$ are the multiples of $vec(2,-3)$" if you want;
  these are the same thing.
  You could even say
  "the eigenvectors with eigenvalue $8$ are the multiples of $vec(200,-300)$"
  and still get credit, but that's silly.

== [RECAP] Summary

To summarize the story above:

- We had the matrix $A = mat(5, -2; 3, 10)$ and wanted to find $lambda$'s for which
  the equation
  $ mat(5, -2; 3, 10) vec(x,y) = lambda vec(x,y) $
  had solutions other than $x=y=0$.

- We realized that guessing $lambda$ was never going to fly,
  so we went out of our way to cherry-pick $lambda$ to make sure the system was degenerate.
  The buzzwords for this are "find the roots of the characteristic polynomial",
  but I wanted to show that it flows naturally from the end goal.

- For the two values of $lambda$ we cherry-picked,
  we know the system of equations is degenerate.
  So we solve the two degenerate systems and see what happens.

In lectures and notes, the last two bullets are separated as two different steps,
to make it into a recipe.
But don't lose sight of how they're connected!
I would rather call it the following interlocked thing:

- We cherry-pick $lambda$ to make sure the system doesn't just solve to $x=y=0$.
- To do the cherry-picking, ensure $det(A - lambda I) = 0$
  so that our system is degenerate.

== [RECIPE] Calculating all the eigenvalues

To repeat the story:

#recipe(title: [Recipe for finding the eigenvectors and eigenvalues])[
  Given a matrix $A$, to find its eigenvectors and eigenvalues:

  1. Find all the values of $lambda$ such that, if you subtract $lambda$ from every diagonal
    entry of $A$ (that is, look at $A - lambda I)$,
    the resulting square matrix of coefficients has determinant $0$.
  2. For each $lambda$, solve the degenerate system and output the solutions to it.
    (You should find there is at least a one-dimensional space of solutions.)
]

#remark[
  Eigenvectors are sometimes grouped into so-called _eigenlines_ because
  every multiple of an eigenvector is also an eigenvector.
  For example, if you get $2x + y = 0$ for $lambda = 2$,
  any of the following outputs is often acceptable:

  - "Any multiple of $vec(1, -2)$ is an eigenvector for $lambda = 2$"
  - "Any multiple of $vec(-1, 2)$ is an eigenvector for $lambda = 2$"
  - "Any multiple of $vec(100, -200)$ is an eigenvector for $lambda = 2$"
  - ...

  And in practice people will just say "$vec(1,-2)$ is _the_ eigenvector for $lambda = 2$"
  and the "any multiple of" is understood.
]

#sample[
  Compute all eigenvalues and eigenvectors of $ A = mat(4, 1; 2, 3). $
]
#soln[
  We follow the recipe:
  1. We compute $A - lambda I$, where
    $I$ is the identity matrix:
    $ A - lambda I = mat(4, 1; 2, 3) - lambda mat(1, 0; 0, 1) = mat(4 - lambda, 1; 2, 3 - lambda) . $
    Now, compute the determinant of $A - lambda I$ and set it equal to zero:
    $ det (A - lambda I) = (4 - lambda) (3 - lambda) - (2 dot 1) = (4 - lambda) (3 - lambda) - 2 . $
    Expanding this:
    $ (4 - lambda) (3 - lambda) = 12 - 7 lambda + lambda^2 , $ so the
    equation becomes:
    $ 12 - 7 lambda + lambda^2 - 2 = 0 ==> 0 = lambda^2 - 7 lambda + 10 = (lambda-2)(lambda-5). $
    Solving for $lambda$ gives $lambda = 2$ or $lambda = 5$.
  2. There are two cases:
    - For $lambda = 5$, solve
      $(A - 5 I) bf(v) = 0$:
      $ A - 5 I = mat(- 1, 1; 2, - 2) ==> mat(- 1, 1; 2, - 2) vec(x, y) = vec(0, 0) . $
      This gives the equation $- x + y = 0$,
      so the eigenvector is $bf(v)_1 = vec(1, 1)$ as well as any multiple of it.

    - For $lambda = 2$, solve $(A - 2 I) bf(v) = 0$:
      $ A - 2 I = mat(2, 1; 2, 1) ==> mat(2, 1; 2, 1) vec(x, y) = vec(0, 0) . $
      This gives the equation $2 x + y = 0$, so the eigenvector is
      $bf(v)_2 = vec(1, - 2)$ or any multiple of it.

  In conclusion, $vec(1,1)$ and its multiples are the eigenvectors for $lambda = 5$
  and $vec(1,-2)$ and its multiples are the eigenvectors for $lambda = 2$.
]

#sample[
  Compute the eigenvalues and eigenvectors of the matrix $ A = mat(3, 3; 4, - 1). $
]
#soln[
  We follow the recipe:
  1. First, we compute $A - lambda I$:
    $ A - lambda I = mat(3, 3; 4, - 1) - lambda mat(1, 0; 0, 1) = mat(3 - lambda, 3; 4, - 1 - lambda) . $
    To find the eigenvalues, we set the determinant of $A - lambda I$ equal to zero:
    $ det (A - lambda I) = upright("det") mat(3 - lambda, 3; 4, - 1 - lambda)
      = (3 - lambda) (- 1 - lambda) - (3 dot 4) = (3 - lambda) (- 1 - lambda) - 12 . $
    Expanding this expression:
    $ (3 - lambda) (- 1 - lambda) = - 3 - 3 lambda + lambda + lambda^2 = lambda^2 - 2 lambda - 3 . $
    Now, substitute this into the equation:
    $ lambda^2 - 2 lambda - 3 - 12 = 0 ==> 0 = lambda^2 - 2 lambda - 15 = (lambda-5)(lambda+3) . $
    Solving for $lambda$ gives $lambda = 5$ or $lambda = -3$.

  2. Now, we find the eigenvectors corresponding to each eigenvalue.
    - For $lambda = 5$, we solve $(A - 5 I) bf(v) = 0$.
      First, compute $A - 5 I$:
      $ A - 5 I = mat(3 - 5, 3; 4, - 1 - 5) = mat(- 2, 3; 4, - 6) . $
      We now solve the system:
      $ mat(- 2, 3; 4, - 6) vec(x, y) = vec(0, 0) . $
      This gives the equations:
      $ - 2 x + 3 y = 0 , quad 4 x - 6 y = 0 . $
      From the first equation, we get $x = 3 / 2 y$.
      Therefore, the eigenvectors corresponding to $lambda = 5$
      are the multiples of $vec(3,2)$.
    - For $lambda = - 3$, we solve $(A + 3 I) bf(v) = 0$.
      First, compute $A + 3 I$:
      $ A + 3 I = mat(3 + 3, 3; 4, - 1 + 3) = mat(6, 3; 4, 2) . $
      We now solve the system:
      $ mat(6, 3; 4, 2) vec(x, y) = vec(0, 0) . $
      This gives the equations:
      $ 6 x + 3 y = 0 , quad 4 x + 2 y = 0 . $
      From the first equation, we get $x = - 1 / 2 y$. Therefore, the
      eigenvector corresponding to $lambda = - 3$ is $vec(-1,2)$.

  In conclusion, $vec(3,2)$ and its multiples are the eigenvectors for $lambda = 5$
  and $vec(-1,2)$ and its multiples are the eigenvectors for $lambda = -3$.
]

#sample[
  Compute the eigenvalues and eigenvectors of the matrix
  $ A = mat(2, 9; - 1, 8). $
]

#soln[
  We follow the recipe, but this time we'll find the quadratic polynomial in $lambda$
  we get has a repeated root, a new phenomenon.
  Nothing changes much though, recipe still works fine.

  1. We need to find the matrix $A - lambda I$, where $I$ is the identity
    matrix. First, we compute $A - lambda I$:
    $ A - lambda I = mat(2, 9; - 1, 8) - lambda mat(1, 0; 0, 1) = mat(2 - lambda, 9; - 1, 8 - lambda) . $

    To find the eigenvalues, we set the determinant of $A - lambda I$ equal
    to zero:
    $ det (A - lambda I) &= detmat(2 - lambda, 9; - 1, 8 - lambda) \
      &= (2 - lambda) (8 - lambda) - 9 dot (-1) = (2 - lambda) (8 - lambda) + 9 \
      &= lambda^2 - 10 lambda + 25 = (lambda - 5)^2. $
    This gives $lambda = 5$. So we only have one case!

  2. First, compute $A - 5 I$:
    $ A - 5 I = mat(2 - 5, 9; - 1, 8 - 5) = mat(- 3, 9; - 1, 3) . $
    We now solve the system:
    $ mat(- 3, 9; - 1, 3) vec(x, y) = vec(0, 0) . $
    This gives the equations:
    $ - 3 x + 9 y = 0 , quad - x + 3 y = 0 . $
    From the first equation, we get $x = 3 y$. Therefore, the
    eigenvector corresponding to $lambda = 5$ is $vec(3, 1)$ and its multiples.

  The only eigenvalue of the matrix $A = mat(2, 9; - 1, 8)$ is $lambda = 5$ (with multiplicity 2).
  The corresponding eigenvector is $vec(3, 1)$ and its multiples.
]

#sample[
  Compute the eigenvalues and eigenvectors of the matrix
  $A = mat(1, 2, 0; 0, 3, 0; 0, 1, 4)$.
]

#soln[
  The matrix is $3 times 3$, but that's no big deal.
  1. We need to find the matrix $A - lambda I$, where $I$ is the identity
    matrix. First, we compute $A - lambda I$:
    $ A - lambda I = mat(1, 2, 0; 0, 3, 0; 0, 1, 4) - lambda mat(1, 0, 0; 0, 1, 0; 0, 0, 1) = mat(1 - lambda, 2, 0; 0, 3 - lambda, 0; 0, 1, 4 - lambda) . $
    To find the eigenvalues, we set the determinant of $A - lambda I$ equal to zero:
    $ det (A - lambda I) &= detmat(1 - lambda, 2, 0; 0, 3 - lambda, 0; 0, 1, 4 - lambda) \
      &= (1 - lambda) upright("det") mat(3 - lambda, 0; 1, 4 - lambda)
      &= (1 - lambda)(3 - lambda)(4 - lambda). $
    Setting this equal to $0$ and solving gives $lambda = 1$, $lambda = 3$, $lambda = 4$.

  2. Now, we find the eigenvectors corresponding to each eigenvalue.

    - For $lambda = 1$:
      We solve $(A - I) bf(v) = 0$. First, compute $A - I$:
      $ A - I = mat(0, 2, 0; 0, 2, 0; 0, 1, 3) . $
      We now solve the system:
      $ mat(0, 2, 0; 0, 2, 0; 0, 1, 3) vec(x, y, z) = vec(0, 0, 0) . $
      In other words $2y = 0$, $2y = 0$ and $y + 3z = 0$.
      From the first and second rows, we have $2 y = 0$, so $y = 0$. From
      the third row, we have $z = 0$.
      There are no constraints on $x$ at all.
      Thus, the eigenvector corresponding to $lambda = 1$ is $ vec(1, 0, 0) $
      and all its multiples, i.e. those vectors for which the second and third components are zero.

    - For $lambda = 3$:
      We solve $(A - 3 I) bf(v) = 0$. First, compute $A - 3 I$:
      $ A - 3 I = mat(- 2, 2, 0; 0, 0, 0; 0, 1, 1) . $
      We now solve the system:
      $ mat(- 2, 2, 0; 0, 0, 0; 0, 1, 1) vec(x, y, z) = vec(0, 0, 0) . $
      In other words, $-2x+2y = 0$, $0=0$ and $y+z=0$.
      From the third row, we have $y = - z$. From the first row, we get
      $- 2 x + 2 y = 0$, so $x = y$. Thus, the eigenvector
      corresponding to $lambda = 3$ is:
      $ vec(1, 1, - 1) $
      and its multiples.

    - For $lambda = 4$:
      We solve $(A - 4 I) bf(v) = 0$. First, compute $A - 4 I$:
      $ A - 4 I = mat(- 3, 2, 0; 0, - 1, 0; 0, 1, 0) . $
      We now solve the system:
      $ mat(- 3, 2, 0; 0, - 1, 0; 0, 1, 0) vec(x, y, z) = vec(0, 0, 0) . $
      In other words, $-3x+2y=0$, $-y=0$, $y=0$.
      Hence $x=y=0$ and there are no constraints on $z$.
      Therefore, the eigenvector corresponding to $lambda = 4$ is:
      $ vec(0, 0, 1) $
      and its multiples, i.e. any vector for which the first two components are $0$.

  In conclusion, the eigenvalues of the matrix $A = mat(1, 2, 0; 0, 3, 0; 0, 1, 4)$
  are $lambda_1 = 1$, $lambda_2 = 3$, and $lambda_3 = 4$;
  the corresponding eigenvectors are:
  $ bf(v)_1 = vec(1, 0, 0) , quad bf(v)_2 = vec(1, 1, - 1), quad bf(v)_3 = vec(0, 0, 1) $
  and their multiples.
]

Up until now I picked examples for which the solutions turn out nicely.
Most of the time it's not like that though.

#sample[
  Compute the eigenvalues and eigenvectors of the matrix
  $A = mat(1, 2; 4, 7)$.
]

#soln[
  Keep going, even with terrible numbers.

  1. We need to find the matrix $A - lambda I$, where $I$ is the identity
    matrix. First, we compute $A - lambda I$:
    $ A - lambda I = mat(1, 2; 4, 7) - lambda mat(1, 0; 0, 1) = mat(1 - lambda, 2; 4, 7 - lambda) . $
    To find the eigenvalues, we set the determinant of $A - lambda I$ equal to zero:
    $ det (A - lambda I) = detmat(1 - lambda, 2; 4, 7 - lambda)
      = (1 - lambda) (7 - lambda) - (4 dot 2) = (1 - lambda) (7 - lambda) - 8 . $
    Expanding this expression:
    $ (1 - lambda) (7 - lambda) = 7 - 8 lambda + lambda^2 , $
    so the equation becomes:
    $ 7 - 8 lambda + lambda^2 - 8 = 0 ==> lambda^2 - 8 lambda - 1 = 0 . $
    We now solve the quadratic equation $lambda^2 - 8 lambda - 1 = 0$ using
    the quadratic formula:
    $ lambda = frac(- (- 8) pm sqrt((- 8)^2 - 4 (1) (- 1)), 2 (1)) = frac(8 pm sqrt(64 + 4), 2) = frac(8 pm sqrt(68), 2) = frac(8 pm 2 sqrt(17), 2) . $
    Thus, the eigenvalues are:
    $ lambda_1 = 4 + sqrt(17) , quad lambda_2 = 4 - sqrt(17) . $

  2. Now, we find the eigenvectors corresponding to each eigenvalue.

    - For $lambda_1 = 4 + sqrt(17)$:
      We solve $(A - lambda_1 I) bf(v) = 0$. First, compute $A - lambda_1 I$:
      $ A - lambda_1 I = mat(1 - (4 + sqrt(17)), 2; 4, 7 - (4 + sqrt(17))) = mat(- 3 - sqrt(17), 2; 4, 3 - sqrt(17)) . $
      We now solve the system:
      $ mat(- 3 - sqrt(17), 2; 4, 3 - sqrt(17)) vec(x, y) = vec(0, 0) . $
      This gives the equations:
      $ (- 3 - sqrt(17)) x + 2 y = 0 , quad 4 x + (3 - sqrt(17)) y = 0 . $
      From the first equation, we get $y = frac(3 + sqrt(17), 2) x$.
      Therefore, the eigenvector corresponding to $lambda_1 = 4 + sqrt(17)$ is:
      $ bf(v)_1 = vec(1, frac(3 + sqrt(17), 2)) . $

    - For $lambda_2 = 4 - sqrt(17)$, it's actually exactly the same with $sqrt(17)$
      replaced by $-sqrt(17)$, so I won't repeat it.
      You get the eigenvector
      $ bf(v)_2 = vec(1, frac(3 - sqrt(17), 2)) . $

  In conclusion the eigenvalues of the matrix $A = mat(1, 2; 4, 7)$ are:
  $ lambda_1 = 4 + sqrt(17) , quad lambda_2 = 4 - sqrt(17) . $
  The corresponding eigenvectors are:
  $ bf(v)_1 = vec(1, frac(3 + sqrt(17), 2)) , quad bf(v)_2 = vec(1, frac(3 - sqrt(17), 2)) . #qedhere $
]

== [TEXT] What to expect when solving degenerate systems

When carrying out the recipe for finding eigenvectors and eigenvalues,
after cherry-picking $lambda$, you have to solve a degenerate system of equations.
Since most of the systems of equations you encounter in practice are nondegenerate,
here's a few words of advice on instincts for solving the degenerate ones.

=== Degenerate systems of two equations all look stupid

This is worth repeating:
*degenerate systems of two equations all look stupid*.
Earlier on, we saw the two systems
$
    cases(
      -2x - 2y = 0,
      3x + 3y = 0,
    )
    #h(2em)
    " and "
    #h(2em)
    cases(
      -3x - 2y = 0,
      3x + 2y = 0,
    ).
$
Both look moronic to the eye, because in each equation,
the two equations say the same thing.
This is by design: when you're solving the eigenvector problem,
_you're going out of your way to find degenerate systems_
so that there will actually be solutions besides $x = y = 0$.

In particular: if you do all the steps right,
*you should never wind up with $x = y = 0$ as your only solution*.
That means you either didn't do the cherry-picking step correctly,
or something went wrong when you were solving the system.
If that happens, check your work!

=== Degenerate systems of three equations may or may not look stupid

When you have three or more equations instead, they don't necessarily look as stupid
(although they still can).
For example, consider the system of equations
$
  x + 10 y - 9 z &= 0 \
  3 x + y  + 10 z &= 0 \
  4 x + 11 y + z &= 0
$
which doesn't look stupid.
But again, if you check the determinant, you find out
$ detmat(1,10,-9;3,1,10;4,11,1) = 0. $
So you know _a priori_ that there will be solutions besides $x=y=z=0$.

If it happens, you should fall back on your high school algebra
and solve the system however you learned it in 9th or 10th grade.
The good news is that at least one of the three equations is redundant,
so you can just throw one away and solve for the other two.
For example, in this case we would solve
$
  x + 10 y &= 9z \
  3 x + y  &= -10z
$
for $x$ and $y$, as a function of $z$.
I think this particular example works out to $x = -109/29 z$, $y = 37/29 z$.
And it indeed fits the third equation too.

== [SIDENOTE] Complex eigenvalues

Even in the $2 times 2$ case, you'll find a lot of matrices $M$ with real coefficients
have no eigenvectors.
Here's one example.

Let $ M = mat(cos(60 degree), -sin(60 degree); sin(60 degree), cos(60 degree))
  = mat(1/2, -sqrt(3)/2; sqrt(3)/2, 1/2). $
be the matrix corresponding to rotation by $60$ degrees.
(Feel free to replace $60$ by a different number.)
I claim that $M$ has no real eigenvalues or eigenvectors.

Indeed, if $bf(v) in RR^2$ was an eigenvector,
then $M bf(v)$ needs to point in the same direction as $bf(v)$, by definition.
But that can never happen: $M$ is rotation by $60 degree$,
so $M bf(v)$ and $bf(v)$ necessarily point in different directions --- $60$ degrees apart.

Nevertheless, let's boldly try this and see what goes wrong in the recipe.
The answer is that you just get some complex numbers instead.


#sample[
  Compute the eigenvalues and eigenvectors of the matrix
  $ A = mat(1 / 2, - sqrt(3) / 2; sqrt(3) / 2, 1 / 2). $
]

#soln[
  Follow the recipe, just don't be scared of complex numbers:
  1. We need to find the matrix $A - lambda I$, where $I$ is the identity
    matrix. First, we compute $A - lambda I$:
    $ A - lambda I = mat(1 / 2, - sqrt(3) / 2; sqrt(3) / 2, 1 / 2) - lambda mat(1, 0; 0, 1) = mat(1 / 2 - lambda, - sqrt(3) / 2; sqrt(3) / 2, 1 / 2 - lambda) . $

    To find the eigenvalues, we set the determinant of $A - lambda I$ equal to zero:
    $ det (A - lambda I) &= detmat(1 / 2 - lambda, - sqrt(3) / 2; sqrt(3) / 2, 1 / 2 - lambda) \
      &= (1 / 2 - lambda) (1 / 2 - lambda) - (- sqrt(3) / 2 dot sqrt(3) / 2) \
      &= (1 / 2 - lambda)^2 + 3 / 4 . $
    Setting this equal to zero and solving, we get
    $ lambda = (1 pm sqrt(3) i) / 2 $
    as the two eigenvalues.

  2. Now, we find the eigenvectors corresponding to each eigenvalue.

    - Choose $lambda_1 = frac(1 + i sqrt(3), 2)$ first.
      We solve $(A - lambda_1 I) bf(v) = 0$.
      First, compute $A - lambda_1 I$:
      $ A - lambda_1 I = mat(1 / 2 - frac(1 + i sqrt(3), 2), - sqrt(3) / 2; sqrt(3) / 2, 1 / 2 - frac(1 + i sqrt(3), 2)) = mat(- frac(i sqrt(3), 2), - sqrt(3) / 2; sqrt(3) / 2, - frac(i sqrt(3), 2)) . $
      We now solve the system:
      $ mat(- frac(i sqrt(3), 2), - sqrt(3) / 2; sqrt(3) / 2, - frac(i sqrt(3), 2)) vec(v_1, v_2) = vec(0, 0) . $
      This gives the equations:
      $ - frac(i sqrt(3), 2) v_1 - sqrt(3) / 2 v_2 = 0 , quad sqrt(3) / 2 v_1 - frac(i sqrt(3), 2) v_2 = 0 . $
      From the first equation, we get $v_1 = i v_2$. Therefore, the
      eigenvector corresponding to $lambda_1 = frac(1 + i sqrt(3), 2)$ is:
      $ bf(v)_1 = vec(i, 1) $
      and its multiples.
    - When $lambda_2 = frac(1 - i sqrt(3), 2)$, all the $i$'s flip to $-i$'s and nothing else changes.
      The eigenvector corresponding to $lambda_2 = frac(1 - i sqrt(3), 2)$ is thus
      $ bf(v)_2 = vec(-i, 1) $
      and its multiples.

  In conclusion, the two eigenvalues are
  $ lambda_1 = frac(1 + i sqrt(3), 2) , quad lambda_2 = frac(1 - i sqrt(3), 2) . $
  and the corresponding eigenvectors are:
  $ bf(v)_1 = vec(i, 1) , quad bf(v)_2 = vec(- i, 1). #qedhere $
]

== [TEXT] Trace and determinant <sec-trace-det>

#definition(title: [Definition: Trace])[
  The trace is the sum of the diagonal entries of the matrix.
]

Then the following two theorems are roughly true:

- The trace of a matrix equals the sum of the eigenvalues, either real or complex.
- The determinant of a matrix equals the product of the eigenvalues, either real or complex.

I say "roughly" because there is a caveat:
most of the time, if you have an $n times n$ matrix,
then there will be $n$ different eigenvalues (if you allow complex ones).
You probably noticed this above.
However, sometimes you'll run into a matrix for which there are fewer than $n$,
and some of the eigenvalues are "repeated",
like the example we got where $(lambda-5)^2 = 0 ==> lambda = 5$.
You need to define repetition correctly to handle these edge cases;
we'll do so in @sec-multiplicity.

== [SIDENOTE] Application of eigenvectors: matrix powers <sec-matrix-power>

I couldn't resist including this because
it shows you a good use of eigenvalues in a seemingly unrelated problem,
and also reinforces the idea that I keep axe-grinding:
#idea[
  If you have a linear operator $T$,
  and you know the outputs of $T$ on _any_ basis, that tells you all the outputs of $T$.
]

Okay, so here's the application I promised you.
#sample[
  Let $M$ be the matrix $mat(2,1;0,3)$.
  Calculate $M^(100)$.
]
At first glance, you might think this question is obviously impossible without a computer!
Raising a matrix to the $100$th power seems like it would require $100$ matrix multiplications.
But I'll show you how to do it with eigenvectors.

#soln[
  First, we compute the eigenvectors and eigenvalues of $M$.
  If you follow the recipe, you'll get the following results:

  - The vector $vec(1,0)$ is an eigenvector with eigenvalue $2$ (as is any multiple of $vec(1,0)$),
    because $M vec(1,0) = vec(2,0) = 2 vec(1,0)$.
  - The vector $vec(1,1)$ is an eigenvector with eigenvalue $3$ (as is any multiple of $vec(1,1)$),
    because $M vec(1,1) = vec(3,3) = 3 vec(1,1)$.

  Now the trick is the following:
  it's really easy to apply $M^(100)$ to the _eigenvectors_,
  because it's just multiplication by a constant.
  For example, the first few powers of $M$ on $vec(1,0)$
  each double the vector, since they are all eigenvectors with eigenvalue $2$; that is:
  $
    M vec(1,0) &= vec(2,0) \
    M^2 vec(1,0) &= M vec(2,0) = vec(4,0) \
    M^3 vec(1,0) &= M vec(4,0) = vec(8,0) \
    &dots.v
  $
  and so on, until
  $ M^(100) vec(1,0) = 2^(100) vec(1,0). $
  By the same token:
  $ M^(100) vec(1,1) = 3^(100) vec(1,1). $
  So now we know the outputs of $M^(100)$ at two linearly independent vectors.
  It would be sufficient, then, to use this information to
  extract $M^(100) (ee_1)$ and $M^(100) (ee_2)$.
  We can now rewrite this as
  $
    M^(100) vec(1,0) = vec(2^(100), 0); #h(2em)
    M^(100) vec(0,1) = M^(100) vec(1,1) - M^(100) vec(1,0) = vec(3^(100) - 2^(100), 3^(100)).
  $
  Thus encoding $M$ gives the answer:
  $ M^(100) = mat(2^(100), 3^(100)-2^(100); 0, 3^(100)). #qedhere $
]

== [TEXT] Why you should care about a nice basis

We know that a square matrix $T$ is really just
a linear map from $V$ to $V$.
What's the simplest type of linear map?
It would just be multiplication by some scalar $lambda$,
which would have associated matrix (in any basis!)
$
  T = mat(
    lambda, 0, dots.c, 0;
    0, lambda, dots.c, 0;
    dots.v, dots.v, dots.down, dots.v;
    0, 0, dots.c, lambda
  ).
$
That's perhaps _too_ simple, though.
If we had a fixed basis $bf(v)_1$, ..., $bf(v)_n$
then another very "simple" operation
would just be scaling each basis element $bf(v)_i$ by $lambda_i$,
i.e. a *diagonal matrix* of the form
$
  T = mat(
    lambda_1, 0, dots.c, 0;
    0, lambda_2, dots.c, 0;
    dots.v, dots.v, dots.down, dots.v;
    0, 0, dots.c, lambda_n
  ).
$
These maps are more general.
Indeed, you can, for example, compute $T^(100)$ in a heartbeat:
the map sends $bf(v)_i -> lambda_i^(100) bf(v)_i$.
(Try doing that with an arbitrary $n times n$ matrix.)

Of course, most linear maps are probably not that nice.
Or are they?
#example(title: [Getting lucky])[
  Let $V$ be some two-dimensional vector space
  with $bf(v)_1$ and $bf(v)_2$ as basis elements.
  Let's consider a map $T : V -> V$
  by $bf(v)_1 |-> 2 bf(v)_1$ and $bf(v)_2 |-> bf(v)_1 + 3 bf(v)_2$,
  which you can even write concretely as
  $ T = mat(2, 1; 0, 3) quad "in basis" bf(v)_1, bf(v)_2. $
  This doesn't look anywhere as nice until we realize we can rewrite it as
  $
    bf(v)_1 &|-> 2 bf(v)_1 \
    bf(v)_1 + bf(v)_2 &|-> 3(bf(v)_1 + bf(v)_2).
  $
  So suppose we change to the basis $bf(v)_1$ and $bf(v)_1 + bf(v)_2$.
  Thus in the new basis,
  $ T = mat(2, 0; 0, 3) quad "in basis" bf(v)_1, bf(v)_1 + bf(v)_2. $
  So our completely random-looking map,
  under a suitable change of basis,
  looks like the very nice maps we described before!
]
In the rest of this chapter, we will be _making_ our luck,
and we will see that our better understanding of matrices
gives us the right way to think about this.

#warning(title: [Warning on assumptions])[
  Most theorems in the rest of this chapter only work for
  - finite-dimensional vector spaces $V$,
  - with complex scalars, i.e. $CC$-vector spaces.
  On the other hand, the definitions work fine without
  these assumptions.
]

== [TEXT] Eigenspaces

In the "getting lucky" example, we saw that there were two very nice
vectors, $bf(v)_1$ and $bf(v)_1 + bf(v)_2$, for which $T$ did something very simple.
These are exactly the eigenvectors.
Note there is no mention of a basis anywhere in the definition of eigenvector.

We will sometimes abbreviate
"$bf(v)$ is an eigenvector with eigenvalue $lambda$"
to just "$bf(v)$ is a $lambda$-eigenvector".

#example(title: [An example of an eigenvector and eigenvalue])[
  Consider the example earlier with
  $T = mat(2, 1; 0, 3)$.
  + Note that $bf(v)_1$ and $bf(v)_1 + bf(v)_2$ are
    $2$-eigenvectors and $3$-eigenvectors.
  + Of course, $5 bf(v)_1$ is also a $2$-eigenvector.
  + And, $7 bf(v)_1 + 7 bf(v)_2$ is also a $3$-eigenvector.
]
So you can quickly see the following observation.
#exer[
  Show that the $lambda$-eigenvectors, together with ${bf(0)}$
  form a subspace.
]
#definition(title: [Definition: Eigenspace])[
  For any $lambda$, we define the $lambda$-*eigenspace*
  as the set of $lambda$-eigenvectors together with $0$.
]
This lets us state succinctly that
"$2$ is an eigenvalue of $T$
with one-dimensional eigenspace spanned by $bf(v)_1$".

Unfortunately, it's not exactly true that eigenvalues always exist.
#example(title: [Eigenvalues need not exist])[
  Let $V = RR^2$ and let $T$ be the map
  which rotates a vector by $90 degree$
  around the origin.
  Then $T(bf(v))$ is not a multiple of $bf(v)$ for any $bf(v) in V$,
  other than the trivial $bf(v) = bf(0)$.
]

However, it is true if we work with $CC$-vector spaces instead,
because polynomials with complex coefficients always have roots.
#thm[Eigenvalues always exist over $CC$][
  Let $V$ be a finite dimensional $CC$-vector space.
  Then if $T : V -> V$ is a linear map,
  there exists an eigenvalue $lambda in CC$.
] <thm-eigen-exist>
#proof[
  (From Axler's _Linear Algebra Done Right_.)
  The idea behind this proof is to consider "polynomials" in $T$.
  For example, $2T^2 - 4T + 5$ would be shorthand for $2T(T(bf(v))) - 4T(bf(v)) + 5bf(v)$.
  In this way we can consider "polynomials" $P(T)$;
  this lets us tie in the fact that complex polynomials have roots.
  These polynomials behave nicely:
  #exer[
    Show that $P(T) + Q(T) = (P + Q)(T)$ and $P(T) compose Q(T) = (P dot Q)(T)$.
  ]

  Let $n = dim V < oo$ and fix any nonzero vector $bf(v) in V$,
  and consider vectors $bf(v)$, $T(bf(v))$, ..., $T^n (bf(v))$.
  There are $n + 1$ of them,
  so they can't be linearly independent for dimension reasons;
  thus there is a nonzero polynomial $P$ such that $P(T)$
  is zero when applied to $bf(v)$.
  WLOG suppose $P$ is a monic polynomial,
  and thus $P(z) = (z - r_1) dots.c (z - r_m)$ say.
  Then we get
  $ 0 = (T - r_1 op("id")) compose (T - r_2 op("id")) compose dots.c
    compose (T - r_m op("id"))(bf(v)) $
  (where $op("id")$ is the identity matrix). This means at least one of
  $T - r_i op("id")$ is not injective, i.e. has a nontrivial kernel,
  which is the same as an eigenvector.
]
So in general we like to consider $CC$-vector spaces.
This is not a big loss:
any real matrix can be interpreted as a complex matrix
whose entries just happen to be real, for example.

== [TEXT] The Jordan form

So that you know exactly where I'm going,
here's the main theorem.
#definition(title: [Definition: Jordan block])[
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

== [TEXT] Nilpotent maps

Bear with me for a moment. First, define:
#definition(title: [Definition: Nilpotent map])[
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

== [TEXT] Reducing to the nilpotent case

#definition(title: [Definition: Invariant subspace])[
  Let $T : V -> V$. A subspace $W subset.eq V$
  is called $T$-*invariant*
  if $T(bf(w)) in W$ for any $bf(w) in W$.
  In this way, $T$ can be thought of as a map $W -> W$.
]
In this way, the Jordan form is a decomposition of $V$ into invariant subspaces.

Now I'm going to be cheap, and define:
#definition(title: [Definition: Indecomposable map])[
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

== [SIDENOTE] Proof of nilpotent Jordan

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

== [TEXT] Algebraic and geometric multiplicity <sec-multiplicity>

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
#definition(title: [Definition: Geometric and algebraic multiplicity])[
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

== [TEXT] Characteristic polynomials, and Cayley-Hamilton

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
#remark[
  The Cayley-Hamilton theorem holds for real vector spaces too,
  because any real matrix can be regarded
  as a matrix with complex coefficients.
]

== [EXER] Exercises

#prob[
  Compute the eigenvalues and eigenvectors for the following matrices:
  $ A = mat(1,1;1,1), quad B = mat(5,1;2,4), quad C = mat(9,0;0,9), quad D = mat(6,1;0,6). $
] <exer-eigen-warmup>

#prob[
  Give an example of a $2 times 2$ matrix $T$ with four nonzero entries
  whose eigenvalues are $5$ and $7$.
  Then compute the corresponding eigenvectors.
] <exer-eigen-example>

#prob[
  Compute the eigenvectors and eigenvalues of the $6 times 6$ matrix
  $ mat(5,0,0,0,0,0; 0,-9,0,0,0,0; 0,0,5,0,0,0; 0,0,0,0,0,0; 0,0,0,0,8,0; 0,0,0,0,1,8). $
  (You can do this question without using any determinants.)
] <exer-eigen-6x6>

#prob[
  Using the procedure described in @sec-matrix-power, show that
  $ mat(4,3;6,7)^(20) = mat(33333333333333333334, 33333333333333333333;
    66666666666666666666, 66666666666666666667). $
  (Each number on the right-hand side is $20$ digits.)
] <exer-eigen-power>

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

#prob[Switcharoo][
  Let $V$ be the $CC$-vector space
  with basis $bf(v)_1$ and $bf(v)_2$.
  The map $T : V -> V$ sends $T(bf(v)_1) = bf(v)_2$ and $T(bf(v)_2) = bf(v)_1$.
  Determine the eigenspaces of $T$.
]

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
