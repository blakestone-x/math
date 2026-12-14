# Two rare distances at two million points

**Theorem.** Let \(P\) be any set of \(n\ge2{,}000{,}000\) distinct points in the Euclidean plane. Then \(P\) realizes two different positive distances each occurring on at least one and at most \(n\) unordered pairs.

This is an explicit sufficient bound for the first [Erdős–Pach question](https://www.erdosproblems.com/132), improving the earlier [five-million bound][earlier]. It does not settle the assertion at every order, or give a growing lower bound on the number of rare distances. For qualitative divergence without an explicit threshold and a separate asymptotic power bound, see [Mehta](https://aixiv.online/abs/2612.02370) and [Davis](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). No claim of historical priority, formal certification, or external peer review is made.

## Proof

There are at least two realized distances because planar equidistant sets have at most three points. The elementary diameter bound is at most \(n\) pairs: every diameter is uniquely exposed as an unordered pair of supporting extrema on an open arc of directions, and in a half-turn of the direction those pairs are constant between hull-edge normal events. There are at most as many such events as hull edges; in the collinear case there is only one diameter pair. This is the same elementary argument as in [2741][earlier].

Assume fewer than two distinct lengths have at most \(n\) realizations. Then the diameter is rare and every other realized positive length occurs at least \(n+1\) times. In particular the second-largest length is rich. If \(L\) counts the realized positive distances, then
\[
          1+(L-1)(n+1)\le\binom{n}{2},\qquad L\le n/2 .
\]
Scale the second-largest length to one and let \(U\) be all endpoints of the two largest lengths, \(g=|U|/n\), and \(H\) the largest number of points of \(U\) on a positive-radius circle. Write \(A\) for the diameter endpoints and \(B=U\setminus A\). Define \(c\) from the original \(U\): mark positions \(3,\ldots,d-2\) in every ordered original diameter fan of size \(d\ge5\), mark every site of \(B\) with exactly one unit neighbor, and divide the number of unmarked sites of \(U\) by \(n\). No center-dependent trimming or repeated removals are used. This is literally the number called \(C\) in [2758][small] and \(c\) in [2759 v2][terminal].

We also use \(g>1-c/2\) under the supposed failure. Indeed, by the [original fan and unit count][terminal] the marked diameter mates have no unit neighbor, and the other marked points each have one. If the fraction of the latter among all \(P\) is \(j\), deleting the marks from \(U\) loses at most \(jn\) unit pairs. On the remaining \(cn\) points, the original unit distance is either absent, largest or second-largest, so it has at most \(3cn/2\) pairs by the diameter bound or Vesztergombi's [second-distance bound](https://doi.org/10.1016/0012-365X(87)90027-6). The original unit length was rich, yielding \(1<3c/2+j\) and \(g\ge c+j>1-c/2\). Independently [2752][large] gives \(g>2/3\).

Here is the complete matching of the independently verified seeds to the terminal. The indicated seed row gives \(H/n\) **strictly greater** than the terminal's entry, all in exact rationals:
 
| Original retained fraction \(c\) | Applicable seed premise | Required \(H/n\) in [2759 v2][terminal] |
| --- | --- | ---: |
| \([.65,1]\) | [2752][large], \(g>2/3\) | .0085 |
| \([.64,.65)\) | [2752][large], \(g>.675\) | .010 |
| \([.62,.64)\) | [2752][large], \(g>.68\) | .011 |
| \([.61,.62)\) | [2752][large], \(g>.69\) | .013 |
| \([.60,.61)\) | [2758][small], \(c\le .61\) | .016 |
| \([.58,.60)\) | [2758][small], \(c\le .60\) | .0175 |
| \([.56,.58)\) | [2758][small], \(c\le .58\) | .021 |
| \([.53,.56)\) | [2758][small], \(c\le .56\) | .024 |
| \([0,.53)\) | [2758][small], \(c\le .53\) | .028 |

The half-open intervals partition \([0,1]\) exactly. Both seeds and the terminal use the **same original** \(n,P,U,H\), so the terminal gives two rare distances in \(P\), the contradiction. \(\square\)

## Exact proof inputs

- [2752: large-retained-pool seed][large], theorem SHA-256 `6f96335489ad92592d98f548808693bc80659a6df6b44ca9bb7e7ee07bd94722`.
- [2758: small-retained-pool seed][small], theorem SHA-256 `18165446e951b50457e4a1130a879dac7c2dbce8f4c36999189fb2173e1046ae`.
- [2759 v2: density-dependent terminal][terminal], theorem SHA-256 `b8480c21586b4cdccd542cdc405330764815e33da388b5d1318362c87c646b37`.

The inputs each have a complete proof and exact replay instructions at the pinned links. The final composition is the displayed analytic implication.

[earlier]: https://github.com/blakestone-x/math/blob/a7ad09490ab5ff68ca780c89e25e9c628f563594/Erdos-132-convex-lattice/five-million-cutoff-synthesis-2741/theorem.md
[large]: https://github.com/blakestone-x/math/blob/942dc8b7a88d8e7e6da3ccef5cfda04c6da6c70f/Erdos-132-convex-lattice/all-pairs-lag-seed-2752/theorem.md
[small]: https://github.com/blakestone-x/math/blob/fdaee6febd172884767d20d3c91580def67bbf31/Erdos-132-convex-lattice/b-cycle-angle-energy-2758/theorem.md
[terminal]: https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md
