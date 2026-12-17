# Independent audit: cubic Double Slab and its tension transition

**Date:** 2026-12-17 UTC  
**Text reviewed:** v1, SHA-256 `dc43933be5f18dbd82891985a5bef50595b327601c2ae712ba07ded9e841974b`  
**Verdict:** PASS, internal mathematical review. No external peer review, formal certification or priority assessment is implied.

## BV isolation, with no smoothness restriction on the competitor

A single chamber's derivative uses only the incident interfaces, with multiplicity one. Projecting the signed vertical derivative controls the variation of its slice mass; slicing its horizontal derivative gives the slice perimeter integral. Both positive measures are dominated by the projected full interface area. For a small set of area \(w\) on the transverse torus, the two regular cuts have total trace at most \(2w+\zeta\) by averaging. The unwrapped perimeter grows by at most \(4w+2\zeta\), and \(2\sqrt\pi-4\sqrt w>2\sqrt2\) for \(w\le1/64\).

I reconstructed the scalar trace estimate in [3382, §2](https://github.com/blakestone-x/math/blob/210a1b82a0dd885b82a9b2400184287d1c119342/Square-Partitions/cubic-three-torus-slab-lens-3382/theorem.md). For positive essential infimum \(m_0\), the two nonnegative smoothed terms \(\lambda_\delta\pm f_\delta'\), left and right respectively, give the upper limit
\[
 \frac{\lambda(I)+2f(s)-f(p)-f(q)}{\sqrt{m_0}}
       +2(\sqrt{f(p)}+\sqrt{f(q)}-2\sqrt{f(s)})
\]
for the weighted integral. If the endpoint sum bounds \(\lambda(I)\), letting \(f(s)\to m_0\) gives at most \(2(\sqrt{f(p)}+\sqrt{f(q)}-\sqrt{m_0})\), contradicting the strict length condition by Fatou. At zero infimum direct variation splitting suffices.

For the basin, the quarter-interval averages are at most \(4\Delta/\rho\); the chosen cutoff doubles this bound, leaving a positive-measure choice of good endpoints. In the only intervals needing the trace test, total variation is at most \(2\eta\), hence \(M=3\eta=24\Delta/\rho<\rho^2/8\le1/72\). This gives both \(M<1/64\) and \(4\sqrt M<2\sqrt2|I_i|\). The joining arcs use the variation of the preceding label; all six endpoint errors cancel. At equality one can choose nearly pure times in all three interiors, and use just the vertical projection between consecutive such times. Its total mass must be 3. Thus all horizontal variation vanishes; three jumps on the circle with all labels present are exactly the desired slabs. This argument allows arbitrary changes of topology and does not require that the competitor have the reference volumes.

## Scalar ties and the onset

I checked the pinned [single-chamber Theorem 1.1](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/build/paper.tex) directly as an input, not a two-volume theorem. At \(1/\pi\) the extra scalar minimizer is a shortest-axis tube of radius \(1/\pi\). A lone tube cannot project inside the total width left by two disjoint parallel slabs. Two tied tubes in the complement of one slab have their normal-coordinate centers forced to the same midpoint. Distinct in-face directions then intersect, and parallel axes are at distance at most \(1/2<2/\pi\). Thus all three scalar equalities can coexist on \(K\) only as slabs.

Compactness plus the explicit basin gives the uniform open extension. Interior volume continuity follows from two independent volume corrections on a spanning tree of the label adjacency graph. At \(u_C\), the chain parameter \(x=3/2-\pi/3\) lies strictly in the embedded range, its cost is 3, and the same branch is below 3 immediately to the left. This proves the stated lower bound for the supremum \(u_*\). Continuity and the basin ensure that deficient minimizers tending to that supremum have a non-slab minimizing limit separated from the entire reference family. There is no assumption that the deficient set is a single interval.

## Invariant competitors and rectangular transfer

For one-dimensional invariance, projection along a primitive integer generator has quotient area \(1/W\), systole \(M/W\), and fibre length \(W\). This yields the scaled area \(uW/M^2\) and perimeter multiplier \(M\). The planar lower bound is strictly above 3 already using \(3.4\sqrt{3(.26)}>3\), and the lens lower bound follows from \(c^2(.26)>1\). The equal-area chain cost \(4uW/M+k_0M\) can attain 3 only for \(W=M=1,\ u=u_C\). When \(M=1\), an integral cross product of unit length forces a zero coordinate of the generator, and the projected lattice has perpendicular generators of lengths \(1/W,1\) by Bézout. This excludes a hexagonal tie and pulls shortest-direction bands back to ordinary coordinate slabs. A two-dimensional closure needs at least three circle jumps of common area \(|k|\) and hence has only coordinate slab equality. These arguments use the types and shortest-axis assertion of [3366](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md).

The rectangular change of variables divides physical perimeter by \(V/L\) and multiplies the components of the normal by \(L/\ell_i\). Equality therefore requires every shorter coordinate derivative to vanish. This gives exactly the rectangular cases specified, including the possibility of a string over the unique shorter circle at \(u_*=u_C\).

## Flat-face rigidity and the derivative

The tangent supports in [Leonardi–Maggi, Theorem 1.1, (1.6)](https://arxiv.org/pdf/1505.06709#page=3) apply locally to the periodic lift. Indeed away from any chosen point the two independent volume fields may be taken supported in the punctured torus: otherwise a nontrivial combination of the two indicators is distributionally constant there, impossible by connectedness and positive volumes. Their smooth corrections give the local almost-minimizing inequality in injective balls, with common constants by a finite cover. If a chamber is a slab, the full face lies in the boundary support. Every tangent support at a face point contains a whole plane. A Y cone and a T cone consist of proper sectors on distinct planes, so no whole plane is contained; all such points are regular. The unique local sheet coincides with the face and the adjacent label is locally constant, thus constant on each connected face. If both faces see the same label, the missing label has perimeter 1, below its scalar bound. Opposite labels force at least one jump on each typical normal segment. Equality at total residual area 1 forces the single remaining parallel interface.

At coexistence \(P\ge3\), \(P_E\ge2\), and joint equality is now exactly the slab case. The chamber-perimeter coefficients of the tension functional are positive in the stated open interval. The formula \(P_\epsilon=(1+2\epsilon)P-3\epsilon P_E\) yields equality only for slabs at negative tension parameter and a strict improving non-slab competitor at positive parameter. Along weighted minimizers as \(\epsilon\downarrow0\), convergence of total isotropic area to 3 and lower semicontinuity imply convergence of all three individual perimeters on each extracted subsequence. This proves the right derivative \(6-3\max P_E<0\), complementing the zero left derivative.

The corner is in the **tension** parameter at fixed volumes. The proof neither identifies the exact isotropic onset \(u_*\) nor settles the full cubic classification.
