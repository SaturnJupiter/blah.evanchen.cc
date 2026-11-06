#import "@local/evan:1.0.0":*

= Vector spaces over other fields

In most of these notes, we do linear algebra over $RR$.
However, it's possible to replace $RR$ with many other structures#footnote[The correct
  term is "field": #link("https://en.wikipedia.org/wiki/Field_(mathematics)").
].
We consider three such replacements:

- $CC$, the complex numbers. This will come up later.
- $QQ$, the rational numbers. Used only in the optional chapter @ch-numfield.
- $FF_2$, the integers modulo $2$. Used only in the optional chapter @ch-lights-out.

Some instructors with more sanity points than me may decide to unilaterally omit this chapter.

== [TEXT] Vector spaces over $CC$

Let's recall our definition of a vector space.

#definition(title: [Definition of a *real* vector space])[
  A *real vector space* $V$ is any set obeying the following two requirements:

  - *Addition axiom*:
    If $bf(v)$ and $bf(w)$ are in $V$, so is $bf(v) + bf(w)$.
  - *Scaling axiom*:
    If $bf(v)$ is in $V$ and $c in RR$, then $c dot bf(v)$ is in $V$.
]

If we replace the word "real" with "complex" everywhere,
everything we did before carries over with no change.


#definition(title: [Definition of a *complex* vector space])[
  A *complex vector space* $V$ is any set obeying the following two requirements:

  - *Addition axiom*:
    If $bf(v)$ and $bf(w)$ are in $V$, so is $bf(v) + bf(w)$.
  - *Scaling axiom*:
    If $bf(v)$ is in $V$ and $z in CC$, then $z dot bf(v)$ is in $V$.
]

(We've changed the letter $c$ to $z$ to emphasize $z$ is now a complex number.)

That's all. End of story.
Scroll through the last however many pages if you don't believe me.
Literally nothing changes if you replace "real" with "complex" and "$RR$" with "$CC$".

#todo[examples]

== [SIDENOTE] Vector spaces over $QQ$

You can also replace the word "real"/"complex" with "rational", and it's also OK.
However, the tradition is to say "$QQ$-vector space" rather than "rational vector space".
As before, this change works fine.
But the examples can feel quite different; these types of vector spaces come up in number theory.

We will only use $QQ$-vector spaces in the optional chapter @ch-numfield.

== [SIDENOTE] Vector spaces over $FF_2$

Hopefully, you've seen $QQ$, $RR$, and $CC$ in your high school education.
But unless you went to a fairly good school or dabbled in computer science,
you might not have seen $FF_2$ before.
What kind of numbers are in $FF_2$?

Unlike, $QQ$, $RR$, or $CC$, which are all infinite:
#idea[
  $FF_2$ has only two "numbers": they are `even` and `odd`,
  which we abbreviate as $0$ and $1$.
]
Since we're introducing a new kind of "number", I need to tell you how to add and multiply.
The rules are the ones you'd expect from grade school:
$
  mono("even") + mono("even") &= mono("even") & #h(1in) mono("even") dot mono("even") &= mono("even") \
  mono("even") + mono("odd") &= mono("odd") & #h(1in) mono("even") dot mono("odd") &= mono("even") \
  mono("odd") + mono("even")  &= mono("odd") & #h(1in) mono("odd") dot mono("even") &= mono("even") \
  mono("odd") + mono("odd")  &= mono("even") & #h(1in) mono("odd") dot mono("odd") &= mono("odd").
$
At this point, you might realize that writing `even` and `odd`
over and over gets annoying really fast, so let's use the abbreviation:
$
  0 + 0 &= 0 & #h(1in) 0 dot 0 &= 0 \
  0 + 1 &= 1 & #h(1in) 0 dot 1 &= 0 \
  1 + 0  &= 1 & #h(1in) 1 dot 0 &= 0 \
  1 + 1  &= 0 & #h(1in) 1 dot 1 &= 1.
$
This new number system is called "mod $2$" by mathematicians.
We're only thinking about remainders upon division by $2$ (that is, even and odd).
Hence, when doing addition this way, we have $1 + 1 = 0$.

To reiterate, $FF_2$ only has two numbers in it, $0$ and $1$, obeying the above rules.
We can then define an $FF_2$-vector space the same way as before;
we just need to be careful that addition and multiplication are always considered modulo $2$.

#example(title: [Example: $FF_2^3$])[
  There are $2^3=8$ possible ordered triples of even/odd:
  $ FF_2^3 = { ⟨0,0,0⟩, ⟨0,0,1⟩, ⟨0,1,0⟩, ⟨0,1,1⟩, ⟨1,0,0⟩, ⟨1,0,1⟩, ⟨1,1,0⟩, ⟨1,1,1⟩ }. $
  They form an $FF_2$-vector space,
  with addition and scaling being done component-wise, e.g.,
  $ ⟨0,1,0⟩ + ⟨0,1,1⟩ = ⟨0+0, 1+1, 0+1⟩ = ⟨0,0,1⟩. $
]

The nice thing about finite-dimensional $FF_2$-vector spaces is that they
actually have finitely many _vectors_ in them,
so we can actually write these more concretely.

#propn[
  Let $V$ be a $n$-dimensional $FF_2$-vector space.
  Then $V$ has $2^n$ vectors.
] <prop-2-to-the-dim>
#exer[
  Prove @prop-2-to-the-dim.
]

In these notes, $FF_2$-vector spaces are only used in the optional chapter @ch-lights-out,
on the #link("https://en.wikipedia.org/wiki/Lights_Out_(game)")[Lights Out game].

== [EXER] Exercises

#exer[
  Let $V$ be an $n$-dimensional _complex_ vector space.
  Prove that $V$ can also be regarded as a real vector space, and that $dim V = 2n$.
]
