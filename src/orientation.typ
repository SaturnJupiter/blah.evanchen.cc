#import "@local/evan:1.0.0":*

= Orientation

There are two things that I'd like every student to know
before diving into the actual math:

- (@sec-instincts) Most of basic linear algebra is about making "common sense" precise; and
- (@sec-roadmap) The high-level roadmap of where we're going,
   and how it's likely to be different from other textbooks you might have seen before.

In @sec-notation we mention some conventions used in this book.

== [TEXT] Develop instincts, then use them <sec-instincts>

In mathematics, there are some fields such as number theory
where theorems can be easy to state but nearly impossible to prove.
The most famous example to the general public may be Fermat's Last Theorem,
which states that $a^n + b^n = c^n$ has no positive integer solutions for $n >= 3$.

The first thing to know is that *undergraduate linear algebra is not like number theory*.#footnote[This
  quote is lifted from an analogous quote in Tom Leinster's _Basic Category Theory_,
  which is another branch of mathematics.
  The situation is quite similar there:
  Leinster goes so far as to say that in beginner-level category theory,
  "to understand the question is very nearly to know the answer".
]
In general, most theorems you will encounter in this course have two distinguishing properties:

1. It will *often seem like the theorem must be true*.
   That is, if you have done enough concrete examples,
   the theorem will often be describing something you instinctively know,
   even if you cannot immediately articulate why.

2. *The proofs will generally not require any "trick"*, or idea coming from thin air.
   Rather, the proofs are generally carried out by carefully
   turning your intuition into a full explanation.
   In the core material, good bookkeeping will tend to trump ingenuity.

There will be some counterexamples to these guidelines, and we'll
point out such surprising moments when you run into them.
However, by default your assumption should be "develop instincts, then use them".

Let's give an example that is familiar to you: systems of linear equations.
Consider the following three systems of equations,
where the numbers have been chosen randomly#footnote[Just kidding they're actually the digits of $pi$.].

#table(
  columns: (auto, auto, auto),
  table.header([Exhibit I], [Exhibit II], [Exhibit III]),
  [
    $
      31 a + 41 b + 59 c &= 26 \
      53 a + 89 b + 79 c &= 32
    $
  ],
  [
    $
      38 p + 46 q + 26 r &= 43 \
      38 p + 32 q + 79 r &= 50 \
      28 p + 84 q + 19 r &= 71
    $
  ],
  [
    $
      69 x + 39 y + 93 z &= 75 \
      10 x + 58 y + 20 z &= 97 \
      49 x + 44 y + 59 z &= 23 \
      7 x + 81 y + 64 z &= 6
    $
  ]
)

If you follow what you learned in high school algebra
(or just ask a computer) it can tell you the answers.
However, even before reaching for paper and pencil,
you may already know what you _expect_ to happen:

- In Exhibit I, the number of variables is less than the number of equations,
  so _very likely_ there will be infinitely many solutions.
- In Exhibit II, the number of variables equals the number of equations, so _very likely_ there will be exactly one solution.
- In Exhibit III, the number of variables is greater than the number of equations,
  so _very likely_ there will be no solutions at all.

At the moment, you probably don't have a way to say exactly what "very likely" means,
or exactly why you already have these suspicions.
But you may find that some "common sense" has already taken hold in your head.
We can thus summarize this section by saying:

#goal[
  One major goal of basic linear algebra is to *make this "common sense" precise*.
]

Linear algebra will give you a linguistic framework which will allow you to describe
what you often already unconsciously know.#footnote[Linguistics
  provides another example of a situation where your brain
  instinctively knows things that you haven't consciously realized.
  Here are two examples that would make sense to native English speakers:

  - Suppose you want to insert the expletive "fucking" into "Massachusetts".
    Even though I'm sure your parents or teachers never taught you how to do this,
    you still know the correct insertion is "Massa-fucking-chusetts",
    rather than, say, "Ma-fucking-ssachusetts" or "Massachu-fucking-setts".
    (This example is taken from MIT's _Introduction to Linguistics_ course, 24.900.)

  - Another example from #url("https://zompist.com/kitlong.html") on phonetic restrictions:
    "Every language has a series of constraints on what possible words can occur in the language.
    For instance, as an English speaker you know somehow that _blick_ and _drass_ are possible words,
    though they don't happen to exist, but _vlim_ and _mtar_ couldn't possibly be English."
    This is despite the fact you were never taught what the English constraints are.
]
It does this my giving you a toolbox of new vocabulary and theorem statements
that pin these instincts into place.
For example, you will soon be able to replace the words "very likely"
with "has full rank", or reason in terms of dimensions.
But even though your instructor may ask you to prove things,
or apply vocabulary that is new to you, *you must never lose sight of common sense*.
Develop instincts, then use them.

== [TEXT] An roadmap of the landscape <sec-roadmap>

This book is divided into three phases.

- Phase I introduces the concept of a _vector space_ and a _linear map_.
  We'll define a vector space and a linear map, and be able to see:

  - What a basis of a vector space is, leading us to the concept of dimension
  - How every linear map can be _encoded_ as a matrix,
    and concepts like matrix multiplication fall out naturally.

  One intentional gamble in this book is *our treatment of spaces and maps
  as the primary protagonist; matrices are demoted to supporting characters*.
  This is vastly different from most other undergraduate texts,
  where everything is about matrices from beginning to end.

  This level of abstraction may be more difficult at the outset.
  But these notes are intended for potential future math majors, so I make no apology.
  And there is a reason for paying this initial cost:
  when foundations are done "correctly", future definitions become _much_ easier to think about.

- In Phase II, we will reap the benefits of the abstractions in Phase I.
  For example, we are able to define the determinant much earlier than other textbooks,
  by means of the wedge product.
  From our definition, the formula for a determinant,
  and properties like $det(S T) = det(S) det(T)$, will appear for free.

- In Phase III, we finally introduce the dot product,
  upgrading our ordinary vector spaces into an inner product space instead.
  This usually happens earlier in other treatments,
  but we made the intentional decision to postpone the dot product as much as possible
  just to showcase how much we're able to do with ordinary vector spaces in Phases I and II.

== [TEXT] Conventions used in this book <sec-notation>

=== Conventions for notations

The sets $RR$, $QQ$, $CC$ denotes the set of real numbers, rational numbers, and complex numbers.
The symbol $:=$, borrowed from computer science, means "is defined as".

For variable names:

- Vectors will always be denoted by lowercase bold letters.
  Examples: $bf(v)$ or $bf(w)_3$.
- Linear maps and matrices will always be denoted by uppercase Roman letters.
  Examples: $A$, $M$, $T$.
- Vector spaces and sets are also denoted by uppercase Roman letters, like $V$.
- Real numbers are denoted by lowercase Roman or Greek letters.
  Examples: $c$, $n$, $r$, or $lambda$.

When we discuss $RR^n$, we always consider the elements as _column_ vectors;
the notation $ vec(x_1, dots.v, x_n) $ is most accurate.
However, this uses up a lot of space, so we also permit the shorter version
$ ⟨x_1, ..., x_n⟩ := vec(x_1, dots.v, x_n) $
(note the use of angle brackets).

The vectors $bf(e)_1$, $bf(e)_2$, ..., $bf(e)_n$ always specifically refer to the
standard basis vectors for $RR^n$:
$
  bf(e)_1 := vec(1,0,dots.v,0), #h(1em)
  bf(e)_2 := vec(0,1,dots.v,0), #h(1em)
  ..., #h(1em)
  bf(e)_n := vec(0,0,dots.v,n).
$

For the zero vector, we use the notation $bf(0)$.

== Polynomials

The notation $PP_n$ refers to the set of single-variable real polynomials in $x$ of degree at most $n$.
For example, $ PP_2 := { a x^2 + b x + c | a,b,c in RR }$
refers to the set of polynomials which are at most degree $2$.
This notation is slightly non-standard, but it's so common it is hard to avoid.

If we need to refer to the space of _all_ polynomials,
with no constraints on the degree, we instead write $RR[x]$.
You could think of this as $PP_oo$ if you wanted, but $RR[x]$ is the more common notation.

=== Set theory notation

#todo[Explain $in$]
#todo[Explain set builder notation]
