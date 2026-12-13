# Two rare distances in a thin annulus, with any number of occupied radii

**Theorem.** Let $S$ be a set of $n\ge19$ distinct points of the Euclidean plane, and let $m$ be its least positive distance. Suppose there exists a point $O$, not necessarily in $S$, such that
$$
      \max_{X\in S\setminus\{O\}} |OX|-
      \min_{X\in S\setminus\{O\}} |OX|
                      \ \le\ \frac{\sqrt3}{2}\,m .
$$
Then at least two distinct positive distances determined by $S$ each occur on at most $n$ unordered pairs.

The width includes equality; when $O$ itself is a site, only the width calculation omits it. All pairs, including center pairs, count in the conclusion. There is no restriction on the number of occupied radii, the angular positions, or the inner radius. This proves this family of [Erdős #132](https://www.erdosproblems.com/132), not the unrestricted plane problem.

## Proof

Scale by $1/m$, preserving the multiplicities, and let $d$ be the second-smallest distinct positive length. Write $r,R$ for the least and greatest positive radii about $O$ in these units. Put
$$
             \varphi=(1+\sqrt5)/2,\qquad d_0=\sqrt{2+\sqrt3}.
$$
A length realized on at most $n$ pairs is called rare. Suppose at most one realized length is rare.

**No center tie.** Suppose $O\notin S$ or $r\ne d$. By [the nonresonant bound, 2050](../annular-nonresonant-2050/theorem.md), failure requires $d=\varphi$ or $d=d_0$. But [the pentagonal case, 2058](../annular-golden-ratio-2058/theorem.md) and [the dodecagonal case, 2061](../annular-dodecagonal-resonance-2061/theorem.md) give two rare lengths in the respective cases under exactly this no-tie condition. This branch includes $r=d$ when $O$ is absent.

**Center tie.** We are left with $O\in S$ and $r=d$. By [2065, Corollary 2 and §4](../center-tie-three-shell-reduction-2065/theorem.md), under the assumed failure:
* $1.06<d\le d_0$;
* at most four distinct lengths occur at or below $R$;
* there are at most three positive radii, since all of them are realized lengths different from one.

If $d=d_0$, [the centered rigidity theorem, 2063](../annular-centered-dodecagonal-resonance-2063/theorem.md) already gives two rare lengths. Thus $d<d_0$. At most two positive radii are excluded by [the two-circle theorem, 2041](../two-concentric-circles-all-orders-2041/theorem.md), which permits the center. With three positive radii $d<e<R$, the four lengths at or below $R$ must be exactly $1,d,e,R$. There are now two exhaustive alternatives.

* If $e^2>d^2+1$, [2067](../center-tie-three-shells-high-middle-radius-2067/theorem.md) applies, using both the strict bound $d<d_0$ and the four-length restriction.
* If $e^2\le d^2+1$, [2068](../center-tie-three-shells-low-middle-radius-2068/theorem.md) applies, including equality.

Both give the desired contradiction. This proves the theorem. $\square$

**The ranks matter.** This proof does not infer that one of the first two lengths must always be rare. The 19-site example in [2063 §4](../annular-centered-dodecagonal-resonance-2063/theorem.md) has the center, a regular unit-side dodecagon, and six outer equilateral apices on alternating sides. Both first lengths are nonrare; the diameter and a shorter chord of the six-apex hexagon supply two rare lengths.
