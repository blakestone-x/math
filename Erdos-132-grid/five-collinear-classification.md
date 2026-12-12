# Five collinear points in a planar eight-distance set: sharp bound and a seventeen-point classification

**Theorem.** For a finite planar set with at most eight distinct positive distances:

- If it contains five collinear points, the largest possible cardinality is **19**. At size 19 the set is unique up to similarity: the usual triangular-lattice hexagon with three points per side.
- If five specified collinear points are **not equally spaced**, the largest possible cardinality is **12**, independent of their spacings. Here 12 is a uniform sharp upper bound, not a claim that every choice of spacings admits a 12-point extension.
- At size 17, every set containing five collinear points has **exactly four** distances whose multiplicity is at most 17. Normalize the five anchors to unit spacing. Their full squared-distance spectrum is \(\{1,3,4,7,9,12,13,16\}\), with the four rare squared distances \(9,12,13,16\). There are 117 configurations for the fixed normalized anchors, before quotienting by reflections.

The 19-point example is classical (Erdős–Fishburn). The upper bound, rigidity, and enumerations here are **conditional on containing five collinear points**. They are not claims about arbitrary planar eight-distance sets.

**Erdős–Pach #132.** The diameter of a set of 17 points appears on at most 17 pairs (the planar diameter theorem). If no other distance were rare, eight other lengths would account for \(8\cdot18>\binom{17}{2}\) pairs. A 17-point counterexample must therefore have at most eight lengths, and the theorem shows it has **no five collinear points**. Configurations having at most four points on every line are *not* ruled out.

## Reduction to the final family

The [two-relation gap proof](five-anchor-two-relations.md) treats all five-anchor lines for which at least two independent equalities hold between positive interval lengths. The only case in which these permit more than 12 points is a five-term arithmetic progression. The [fixed-palette classification](five-collinear-progressions.md) gives the sharp AP maximum 19, uniqueness there, and the complete rare-distance count at size 17. A [12-point witness with six collinear](https://github.com/blakestone-x/math/blob/e8a0ef1649dd68880350a6f586d49c705130a614/Erdos-132-grid/six-collinear.md) contains a non-equally-spaced choice of five of its anchors, proving sharpness of the second bound.

In the only untreated case exactly one independent length equality holds. Four anchors consist of two pairs with a common midpoint, and the eight squared distances on the line are all the allowed colors. Normalize the line as
\[
     -1,\quad 1,\quad -t,\quad t,\quad s,\qquad 0<t<1.
\]
The fifth point is distinct from the four others. The eight squared lengths, required to be distinct, form the polynomial list
\[
 S=(4,\ 4t^2,\ (t-1)^2,\ (t+1)^2,\ (s-1)^2,\ (s+1)^2,\ (s-t)^2,\ (s+t)^2).
\]
We show there are at most **four off-line points** in this family. If a sixth point lies on the line, the earlier six-anchor theorem bounds the entire set by 12; otherwise the result here bounds it by nine.

## Exact bivariate projection

Run [verify_five_rank_one.py](verify_five_rank_one.py) with Python and SymPy 1.14.0. The proof uses polynomial factorization over \(\mathbb Q\), Sylvester resultants, exact Sturm root counts in \((0,1)\), and finally factorization over the real quadratic field \(\mathbb Q(\sqrt5)\).

For an off-line point let the ordered pair of its squared radii from \(-1,+1\) be \(a,b\in S\). Write
\[
 X=a-b,\quad Z=2(a+b)-4,\quad H=4Z-X^2 .
\]
The point's horizontal coordinate is \(X/4\), its squared norm is \(Z/4\), and its squared height is \(H/16>0\). Thus each ordered pair of indices yields at most two points at a given \(t,s\). At each \(c\in\{-t,t,s\}\) some \(w\in S\) must satisfy
\[
     Z+4c^2-2cX-4w=0.                                      \tag{1}
\]

For each of the 64 ordered pairs, form these three groups, each consisting of eight polynomials in \(\mathbb Q[s,t]\). A group containing the zero polynomial imposes no constraint. Factor the other nonzero polynomials; discard irreducible factors dividing \(H\) or an old-color difference, since those roots cannot yield an admissible off-line point with a distinct old spectrum. Drop a pair if \(H\) is identically zero or a nontrivial group has no remaining factor. At a valid real parameter at least one remaining irreducible must vanish in every surviving group.

Choose a factor \(f\) from the smallest group. If \(f\) is univariate in \(t\), retain its root set directly (even if the other conditions might later fail). Otherwise, for each other group not containing \(f\), take the union, over its factors \(g\), of the irreducible \(t\)-factors of \(\mathrm{Res}_s(f,g)\). If \(g\) is vertical it suffices to retain the roots of \(g(t)\). Intersect these unions across groups: the same \(t\) must work in every group. Coprime irreducibles depending on \(s\) have nonzero resultant over \(\mathbb Q(t)\). A common finite \(s\) after specializing \(t\) forces the Sylvester determinant to vanish, **even if leading coefficients vanish**. Vertical factors were handled separately, and a group containing \(f\) places no further restriction on that branch. The checker asserts there are no surviving common-curve branches and no candidate with every group trivial. Taking the union over choices of first factor and running an exact real-root count for each univariate irreducible leaves this distribution:

| Ordered radius pairs surviving projection on a given \(t\)-factor | Number of irreducible factors meeting \(0<t<1\) |
| ---: | ---: |
| 1 | 17 |
| 2 | 22 |
| 7 | 1 |
| 8 | 1 |
| 9 | 2 |

A single real \(t\) is never a root of two distinct irreducible univariate polynomials over \(\mathbb Q\). Thus, away from the four exceptional factors, at most two ordered pairs, hence at most four off-line points, are possible. This is an upper bound: merely surviving a resultant need not correspond to an actual point.

## The four exceptional ratios

At the positive root in \((0,1)\) of each exceptional factor, specialize the original eight-color list and the three groups (1) over \(\mathbb Q(\sqrt5)[s]\). This field also covers the two rational ratios. Reject identically colliding old palettes. For each projected ordered pair, remove factors of the specialized height numerator or forbidden old-color differences, and intersect the three unions of irreducible \(s\)-factors, ignoring any group having an identically zero polynomial. Again no unrestricted \(s\)-branch occurs. All of this is done with exact polynomial identities; no height positivity or reality test is needed to obtain the following upper counts.

| \(t\)-factor | Unique root in \((0,1)\) | Projected pairs | Result at a fixed \(s\) |
| --- | --- | ---: | --- |
| \(t^2+4t-1\) | \(\sqrt5-2\) | 9 | Two possible \(s\)-factors, each supporting just **one** pair |
| \(2t-1\) | \(1/2\) | 9 | No pair |
| \(5t^2-1\) | \(\sqrt5/5\) | 7 | No pair |
| \(3t-1\) | \(1/3\) | 8 | Old colors coincide identically |

Hence the four-off-line bound holds over the entire final family. Together with the prior cases this proves the stated restricted classification and the Erdős–Pach consequence. No global solution or literature-priority claim is made.


The [independent terminal replay](verify_rank_one_terminal.py) rebuilds all 64 radius assignments at each of the four larger projected ratios and obtains the same special-fiber bounds using direct polynomial gcds.

**The remaining case is nonempty.** Remove \((0,0)\) and the center \((2,0)\) from the normalized 19-point hexagon given in the progression proof. The resulting 17-point set has at most four collinear points and still determines the same eight squared distances. In increasing order their multiplicities are \(33,22,19,32,11,7,10,2\); it has four rare distances. Thus the five-collinear restriction cannot by itself force at least nine distances in a 17-point set.
