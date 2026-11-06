#import "@local/evan:1.0.0":*

= Vector spaces over other fields

In most of these notes, we do linear algebra over $RR$.
However, it's possible to replace $RR$ with many other structures#footnote[The correct
  term is "field": #link("https://en.wikipedia.org/wiki/Field_(mathematics)").
].
We consider three such replacements:

- $CC$, the complex numbers. This will come up later.
- $QQ$, the rational numbers.
  This will mostly come up in a few supplemental examples to concepts later on,
  but is not a core dependency and can be safely skipped.
- $FF_2$, the integers modulo $2$.
  Like $QQ$, this is only for optional supplemental examples and can be skipped.

(Some course instructors with more sanity points than me
might decide to unilaterally omit this chapter.)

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
However, the tradition is to write "$QQ$-vector space" rather than "rational vector space".

#definition(title: [Definition of a $QQ$-vector space])[
  A $QQ$-*vector space* $V$ is any set obeying the following two requirements:

  - *Addition axiom*:
    If $bf(v)$ and $bf(w)$ are in $V$, so is $bf(v) + bf(w)$.
  - *Scaling axiom*:
    If $bf(v)$ is in $V$ and $q in QQ$, then $q dot bf(v)$ is in $V$.
]

As before, this change works fine.
But the examples can feel quite different.
These types of vector spaces come up in number theory.

#todo[$QQ(sqrt(2))$ example]

#todo[$RR$]

We'll see $QQ(sqrt(2))$ and things like it later on as a source of examples
of other concepts in Phase I and Phase II.
These examples are just for illustration, and may be helpful to you.
But if they're not, you can safely skip them.

== [SIDENOTE] Vector spaces over $FF_2$

#todo[do i really want to do this smh]

#link("https://en.wikipedia.org/wiki/Lights_Out_(game)")

== [EXER] Exercises
