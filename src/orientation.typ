#import "@local/evan:1.0.0":*

= Orientation

There are two things that I'd like every student to know about these notes
before diving into the actual math:

1. How to think about results in linear algebra; and
2. The high-level roadmap of where we're going,
   and how it's likely to be different from other textbooks you might have seen before.

== [TEXT] How to think about linear algebra

In mathematics, there are some fields such as number theory
where theorems can be easy to state but nearly impossible to prove.
The most famous example to the general public may be Fermat's Last Theorem, which states that
$ a^n + b^n = c^n $
has no positive integer solutions for $n >= 3$.

The first thing to know is that *undergraduate linear algebra is not like this*.#footnote[This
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
   Good bookkeeping will tend to trump ingenuity.

There will be some counterexamples to this, and we'll mention those as we arise.
However, by default your assumption should be that your instincts are often right.

Let's give an example that is familiar to you: systems of linear equations.
Consider the following three systems of equations,
where the numbers have been chosen randomly#footnote[Actually the digits of $pi$.].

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

- In Exhibit I, the number of variables is _less than_ the number of equations,
  so _very likely_ there will be infinitely many solutions.
- In Exhibit II, the number of variables _equals_ the number of equations, so _very likely_ there will be exactly one solution.
- In Exhibit III, the number of variables is _greater than_ the number of equations,
  so _very likely_ there will be no solutions at all.

At the moment, you probably don't have a way to say exactly what "very likely" means,
or exactly why you already have these suspicions.
But you may find that some "common sense" has already taken hold in your head.

We can thus summarize this section by saying:
#goal[
  One major goal of basic linear algebra is to *make this "common sense" precise*.
]
Linear algebra will give you a linguistic framework which will allow you to describe,
in unambiguous and exact terms, what you often already unconsciously know.
For example, you will soon be able to replace the words "very likely"
with "has full rank", or speak in terms of dimensions.
But even though your instructor may ask you to prove things,
or apply vocabulary that is new to you, *you must never lose sight of common sense*.
Develop instincts, then use them.
