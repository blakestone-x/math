# From distinct marks to repeated marks and subdivisions

Use the [original manuscript](../manuscript.md), in particular the
definitions of the two cumulant comparisons in [W, §12.2].
This note concerns arbitrary finite covers with positive couplings
pulled back from a connected base. No transitivity is required.

## Repeated marks

Fix any subset $A$ of base sites. Let $C_X(i_1,\ldots,i_{2r})$
denote the joint cumulant at zero field multiplied by $(-1)^{r-1}$.
For odd lists set $C_X=0$. Extend this notation multilinearly to
fiber sums $S_j$ on a cover.

**Proposition.** Assume the distinct-site comparisons of [W,
Conjecture 12.5] on all even subsets of $A$ of size at least four,
for every choice of the root and its lift. Then the comparison
$$
 C_H(\sigma_x,S_{j_2},\ldots,S_{j_{2r}})
 \ \ge\ C_G(i,j_2,\ldots,j_{2r}),\qquad \pi x=i,
$$
holds for every list in $A$, with arbitrary repetitions. If the
component of $x$ has at least two sheets, the inequality is strict
for every list with a repetition.

In particular the distinct and repeated assertions are equivalent
for each given cover, and all the repeated comparisons on three or
fewer sites hold unconditionally by [W, Theorem 6.7]. The weak
comparison is also implicit in [W, Lemma 6.17] by differentiation
in a marked variable. We give a direct argument retaining strictness.

**Proof.** The coefficients of the nonconstant terms in
$L_X(\mathbf y)=-\log(Z_X(i\mathbf y)/Z_X(0))$ are the signed
cumulants divided by the monomial factorials. They are nonnegative
by [CJN]. On a connected positive graph every even cumulant with
the indicated sign is strictly positive. Indeed, use (2) of the
original manuscript for the first two marks, allowing them to
coincide. Every summand is a nonnegative constant times
$\exp(2L_X-2L_{X-U})$, whose coefficients are nonnegative by
[CJN] and deletion of isolated vertices. For $U=V(X)$ the
constant is positive, and all quadratic coefficients of $L_X$
are strictly positive by (2) at zero field. Exponentiation gives
every monomial of even total degree.

For a spin at $b$,
$$
 \partial_b^2 L_X=1+(\partial_b L_X)^2.
$$
In a list of length greater than two containing two occurrences of
$b$, this writes its signed cumulant as
$$
 C_X(b,b,I)=\sum_{J\subseteq I} C_X(b,J)\,C_X(b,I\setminus J).
 \tag{R1}
$$
Here subsets are of the labeled positions, including repeated marks.
All nonzero factors have smaller order. Fiber sums in $I$ are
permitted by multilinearity.

Induct on the even order, using [W, Theorem 6.7] for distinct
sites at order two. At equal sites the sum includes $C_H(x,x)=1$
and adds strictly positive terms from other lifts in the component
of $x$ whenever available. The distinct case at higher order is
assumed. If the root site repeats, keep the term with the second
mark at $x$ as well and apply (R1) and induction to both factors.

Otherwise pick two repeated nonroot marks at $b$ and retain the
terms with both lifts equal to some $y$ over $b$. For each term of
(R1), exactly one factor contains the specified root $x$. Bound
the other factor below by its base value using induction rooted at
$y$. The bound is independent of $y$. Summing the first factor
over $y$ now gives precisely the fiber sum needed to apply induction
rooted at $x$. This proves the comparison. In both cases the
discarded terms include strictly positive contributions whenever
two lifts over the repeated mark can be chosen in the component
of $x$. $\square$

## Degree-two substitutions

**Corollary.** Subdivide any edges of a given cover and base
compatibly, placing arbitrary strictly positive couplings on the
new edges. One can also attach arbitrary trees and their full lifts.
The rooted signed cumulant comparisons on the reduced base and
cover imply those on the expanded pair, at the effective couplings
specified below. Strict comparisons on all lists lift to strict
comparisons on all lists in components of degree at least two.

**Proof.** It suffices to insert one new site $z$ between distinct
neighbors $u,v$. Let $J_1,J_2$ denote the two strengths.
Summation over $\sigma_z$ at zero field gives a positive constant
times a bond of strength $J$ satisfying
$$
 \tanh J=\tanh J_1\tanh J_2 .
$$
On the cover this operation joins each lift of $u$ to the lift
of $v$ found by transport along its path through the new fiber.
Conditioned on all old spins, the mean of the inserted spin is
$$
 \tanh(J_1\sigma_u+J_2\sigma_v)=\alpha\sigma_u+\beta\sigma_v ,
 \qquad
 \alpha,\beta=\frac{\tanh(J_1+J_2)\pm\tanh(J_1-J_2)}2 .
$$
Both coefficients are strictly positive. For a new leaf use the
single adjacent spin with coefficient $\tanh J_1$.

For distinct marks the new site occurs at most once. Replacing
it by its conditional mean preserves every term of the
moment–cumulant formula. A specified lift gives two specified
neighbor lifts, and a full fiber sum gives the corresponding
neighbor fiber sums since edge transport is bijective. Apply
the reduced comparisons, with repetitions when a neighbor
was already marked. The proposition then supplies all remaining
lists. Iteration proves the corollary. $\square$

The same reasoning allows an arbitrary two-terminal series-parallel
replacement of an edge, with the same transport along every
terminal-to-terminal path. Indeed one may also split a bond into
parallel bonds of the same transport with unchanged sum of strengths.
Their contributions to the Hamiltonian agree for every spin assignment.
Every series-parallel replacement is built by the two operations.
This gives arbitrary internal marked sites as well.

**Simple graphs with many disjoint negative cycles.** Start with
$K_{2d}$, $d\ge2$, with all edges preserving. Add one exchanging
edge parallel to each member of a perfect matching. Give every
added edge strength at most that of its mate. The signed graph
of nonzero differences in the [parallel-edge theorem](parallel.md)
is balanced. Replace every added edge by a two-edge path of the
same effective strength. The base is now simple and two-connected
and contains $d$ vertex-disjoint negative triangles, with arbitrary
positive couplings on the other clique edges. The corollary proves
all the strict signed cumulant comparisons for this family. The
method uses zero-field conditioning and makes no claim about the
strong-field moment comparison after subdivision.

See [W, §3 and Corollary 7.25] for preceding reductions for the
first zero by terminal substitutions, and [the finite check](verify_marks.py)
for examples including a cover without a transitive group of
sheet symmetries.

## References

- [W] Yusuke Watanabe, [A Covering Conjecture for the First Lee–Yang
  Zero of the Ferromagnetic Ising Model](https://arxiv.org/abs/2612.02542v1),
  1 December 2026.
- [CJN] Federico Camia, Jianping Jiang and Charles M. Newman,
  [Erratum to *Monotonicity of Ursell functions in the Ising model*](https://arxiv.org/abs/2611.09151v1),
  6 November 2026, Theorem 1, Remark 1 and Lemma 1. We rely on
  the replacement proof.
