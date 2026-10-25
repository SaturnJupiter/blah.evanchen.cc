#import "@local/evan:1.0.0":*

= Orthonormal bases

#todo[Napkin states this section for general inner product spaces;
  here it's restricted to subspaces of $RR^n$ with the dot product.
  Decide whether to introduce abstract inner products.]

== [TEXT] Orthogonality

Our next goal is to give the geometric notion of "perpendicular".
The definition is easy enough:
#definition[
  Two nonzero vectors $v$ and $w$ in $RR^n$
  are *orthogonal* if $v dot w = 0$.
]

As we expect from our geometric intuition in $RR^n$,
this implies independence:
#lem[Orthogonal vectors are independent][
  Any set of pairwise orthogonal vectors $v_1$, $v_2$, ..., $v_n$,
  with $|v_i| != 0$ for each $i$,
  is linearly independent.
] <lem-orthog-indep>
#proof[
  Consider a dependence
  $ a_1 v_1 + dots.c + a_n v_n = 0 $
  for $a_i$ in $RR$.
  Then $ 0 = v_1 dot (sum a_i v_i) = a_1 |v_1|^2. $
  Hence $a_1 = 0$, since we assumed $|v_1| != 0$.
  Similarly $a_2 = dots.c = a_n = 0$.
]

In light of this, we can now consider a stronger condition on our bases:
#definition[
  An *orthonormal* basis of a
  subspace $V subset.eq RR^n$
  is a basis $e_1$, ..., $e_m$ such that
  $|e_i| = 1$ for every $i$ and
  $e_i dot e_j = 0$ for any $i != j$.
]
#example(title: [$RR^n$ has a standard basis])[
  In $RR^n$ equipped with the standard dot product,
  the standard basis $ee_1$, ..., $ee_n$ is also orthonormal.
]
This is no loss of generality:
#thm[Gram-Schmidt][
  Let $V subset.eq RR^n$ be a subspace.
  Then it has an orthonormal basis.
] <thm-gram-schmidt>
#proof[Sketch of proof][
  One constructs the orthonormal basis explicitly from any basis
  $e_1$, ..., $e_m$ of $V$.
  Define $op("proj")_u (v) = (v dot u) / (u dot u) u$.
  Then recursively define
  $
    u_1 &= e_1 \
    u_2 &= e_2 - op("proj")_(u_1)(e_2) \
    u_3 &= e_3 - op("proj")_(u_1)(e_3) - op("proj")_(u_2)(e_3) \
    &dots.v \
    u_m &= e_m - op("proj")_(u_1)(e_m) - dots.c - op("proj")_(u_(m-1))(e_m).
  $
  One can show the $u_i$ are pairwise orthogonal and not zero.
]
Thus, we can generally assume our bases are orthonormal.

Worth remarking:
#example(title: [The dot product is the "only" inner form])[
  Let $V subset.eq RR^n$ be a subspace,
  and consider _any_ orthonormal basis $e_1, ..., e_m$.
  Then we have that
  $
    (a_1 e_1 + dots.c + a_m e_m) dot (b_1 e_1 + dots.c + b_m e_m)
    = sum_(i,j=1)^m a_i b_j (e_i dot e_j)
    = sum_(i=1)^m a_i b_i
  $
  owing to the fact that the ${e_i}$ are orthonormal.
]
And now you know why the dot product expression is so ubiquitous.

== [EXER] Exercises

#prob[Taiwan IMO camp][
  In a town there are $n$ people and $k$ clubs.
  Each club has an odd number of members,
  and any two clubs have an even number of common members.
  Prove that $k <= n$.
]
