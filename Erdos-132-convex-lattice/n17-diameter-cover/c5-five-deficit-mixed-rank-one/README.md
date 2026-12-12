# No five-deficit diameter pentagon with one mixed two-novel split and two old-only splits

**Theorem.** Consider a subcubic diameter five-cycle with five distinct turn deficits in an at-most-eight-distance planar set of diameter cover at least four. Select the three required leaves with consecutive support sites in trunk traversal. Their three endpoint splits cannot consist of one using both distinct novel labels and two using only old labels. Thus the mixed rank-one chart in the [five-deficit dimension reduction](../c5-five-deficit-dimension/README.md) is empty. No point-count or diameter-multiplicity bound is used.

A leaf splits one deficit into the two angleified distances to the host's two unit trunk neighbors. Every split addend is strictly smaller than its target. In this theorem's chart, both novel angles are therefore below the largest old angle. Three selected sites exist by the [odd-trunk and leaf witness reduction](../c5-nonregular-shape-and-finite-support.md). We work in ordinary convex boundary order, and identify each host with the rim side between its two unit trunk neighbors.

## 1. The largest side determines the two unchosen satellites

A selected leaf cannot lie on the unit arc immediately preceding or following the largest old rim side. If it did, its distance to the other trunk vertex of that largest side would be strictly above the largest old level. Indeed the convex radial order at the host puts the comparator's ray immediately outside the leaf arc on the near-endpoint side. The angle between that ray and the moving ray increases strictly within the host's interior angle, which is less than π. The cosine rule then makes the angleified distance increase strictly, from the adjacent rim length to the unit at the far endpoint. The leaf is strictly inside the arc, so the new distance is nonunit. But neither novel label can exceed the largest old level in this chart. Thus the two unchosen rim sides are exactly the two immediate neighbors of the largest old side. The largest side and the two remaining ones are chosen.

Sort the five distinct old deficits and choose one of the twelve ordinary rim orders up to rotation and reversal. With the unchosen positions fixed as above, choose which of the three selected deficits is the mixed target. The other two each equal a sum of an unordered pair of smaller old levels. With those two triangular sum equations, every old angle is an integer form `p_i m+q_i n+r_i h` in the three unsplit old angles m,n,h. The total deficit is `A m+B n+C h=π` with `(A,B,C)=Σ(p_i,q_i,r_i)`. Substituting out h leaves exactly two variables for strict affine feasibility. Along with the sorted positive angles below π/3, impose the strict sum bound for adjacent old rim angles from the [old-only split proof](../c5-five-deficit-old-only-splits/README.md). Exact Fourier–Motzkin in two variables gives 654 initial charts, 268 sorted feasible charts, and 50 after the neighboring angle inequalities.

## 2. Cyclotomic closure and projected real phases

Use
```
u=exp(−im/C),    v=exp(−in/C),    η=exp(−iπ/C).
```
Across a deficit `p m+q n+r h` the directed unit step is
```
−η^r u^(Cp−Ar) v^(Cq−Br).
```
Read the five rim labels by step two in the star traversal and construct the five unit edge directions by prefix multiplication, first direction one. Their sum P and its conjugate reciprocal Q must vanish. They are Laurent polynomials over the exact field Q(η); clearing only monomials is safe. In this finite affine ledger C is always 1 or 2, so all coefficients lie in Q(i). The verifier checks that P,Q are coprime on each chart: their common loci have no positive-dimensional component. Project to both coordinate axes with the two exact resultants (eliminate v and u respectively).

Set `u=(1−iX)/(1+iX)`, `v=(1−iY)/(1+iY)`, where `X=tan(m/(2C))`, `Y=tan(n/(2C))`. Make each univariate substitution in its resultant and isolate the common real zeros of the numerator's real and imaginary parts. Inclusive rational windows are `[0,.58]` if C=1 and `[0,.27]` if C=2, both covering the physical parameters. Pair the isolating intervals for X and Y on each chart, retaining possible extraneous intersections instead of assuming their joint realizability. The exact root isolation yields 168 paired intervals in all. Fixed-point outward angular and closure tests reject 145 by angle order or aperture, one by rim adjacency, and two by actual edge-sum closure. In particular any near-repeated angle partners not rigorously rejected by these comparisons remain for the next step.

## 3. Leaf reconstruction on the remaining twenty pairs

Reconstruct interval coordinates for the five trunk vertices from the unit edge monomials. To give the exact indexing, label ordinary vertices V0,…,V4 counterclockwise and rim side j from V_j to V_(j+1), with its host V_(j−2). The first oriented star edge starts at V1; subsequent starts have ordinary indices `(1+2j) mod 5`. The turn across that edge is indexed by rim side `2j mod 5`, as in the closure above.

For an old-only leaf, enumerate ordered old addend pairs below the target, retaining pairs whose angular sum can match it. From its left unit neighbor, rotate the host-to-neighbor unit direction forward by the given first old angle. This specifies the candidate leaf. Keep only candidates that may be strictly inside the proper arc, testing the two oriented cross products. Both orders of distinct addends are included.

For the mixed leaf, the [strict angular contraction argument](../c5-five-deficit-dimension/README.md#3-each-leaf-adds-only-finite-ambiguity-above-the-trunk) gives at least one distance to one of its two other nonhost trunk vertices strictly above both novel split angles. That distance is old and nonunit. Enumerate both of these comparator vertices and all five old labels, and intersect its circle with the unit host circle. Concretely, in the host frame let Q be the comparator position, q=|Q|², and ℓ the prescribed old square. The two candidates are
```
W = t Q ± sqrt(1/q−t²) Q^perp,  t=(1+q−ℓ)/(2q).
```
Both branches are included; if a square-root interval has no nonnegative value it is discarded. Keep the candidate only if it may lie strictly within the proper arc. Its two endpoint squares reveal the complete palette together with the five old nonunit squares and the unit. Check all witness distances for compatibility with that one palette and the diameter. All twenty phase pairs reject every leaf assignment.

Arithmetic in these final angular and metric tests is outward rational interval arithmetic, rounding to a grid of denominator 10^30 after basic operations (and using integer square roots on a denominator-10^32 grid). Arctangent and π bounds use alternating sums and Machin's identity. Resultants, gcds and real root isolation are exact. No sample of real supports or phase-space cutoff is assumed.

**Replay:** run `python verify.py` using SymPy 1.14. It generates all profiles and phase-pair isolators rather than embedding particular candidate shapes. The [other rank-one chart](../c5-five-deficit-single-rank-one-finite/README.md) reduces to finitely many configurations; the rank-two charts are not addressed here.
