# 1923 / fresh nonauthor audit / PASS on corrected freeze

Flagship-132, 2026-12-13 UTC. Exact corrected SHA256s:
- theorem.md 5e5a2c31d63368577fd7505439078984843b84b3b65565060f07fe048924ab1c
- verify.py 29c8913e62ef501fbc6d0034c12ead14b41177eb89f7143dd68356a6fd8ab97a
- replay.txt 1076186b5a23506a9193613751190acb9a2a336c4a2a4855c685f76363a65eb3

The only change from initial theorem 2726d7fc… is the reason that the six-vertex angular gaps are <π: one parity alone has spacing 2π/3. This is valid and avoids implying geometric antipodality of nonregular offset triangles. Cold replay is byte-identical. I audited 1919 separately at the exact input 93f0cc87…; importantly that proof does not assume the desired smaller-radius arc survival in the low d² regime.

## One array per index

The two strict downward and rightward comparisons beginning with U_i,T_(i+2) follow from 1919 with P,T,Q=T_i,T_(i+1),T_(i+2). Reversing orientation with U_(i+2),U_(i+1),U_i gives exactly the top-right and bottom-right comparison, because the mate of U_(i+2) is T_(i+2) and the new junction index is i+f+1. All four entries are subunit, by the active order, two-support rule and strict diameter bound on K_1. When a junction is absent its whole row or column disappears, leaving a subrectangle with a unique greatest corner. Only that corner can attain the greatest subunit length d. This proves capacity one even when the off-diagonal entries tie.

Active pairs are the top-left entries. The flank entries cover J_l with T_(l+2) at i=l and T_(l−1) at i=l−f−1. Opposite junctions are excluded by 1919; the remaining junction candidates differ by f+1 or its negative. Thus every relevant pair is counted; only coverage is needed for the upper bound. The independent check.py builds every candidate from both orientations for 3≤f≤8 and checks the unique top corner for all 87,360 possible junction subsets, including sets with opposites for this purely combinatorial check.

## Lower bound on d and consecutive circumradii

For f≥4, the diameter-line spacing gives D≤sec(π/8)<1.084 and p<.172 independently of center positions. At a nonincreasing side step subtracting squared lengths gives 1−|U_i T_(i+2)|²=p+2(T_(i+2)−T_(i+1))·(U_i−U_(i+1)). This uses both cross marks and the middle diameter. The second vector has norm p/x_i, giving d²≥1−3p. This uses only an actual active pair, not availability of a junction.

For every consecutive triple P,T,Q, the vectors UP and UQ are unit, separated by 2β≤π/3 since P,Q are not mates; UT lies strictly between them. Measured on their internal bisector the unique equidistant center has signed coordinate s=p/[2(D cos λ−cos β)]>0. Thus 1−R²=2s cos β−s²≥s(√3−s). The upper bound s≤(D+1)/√3 uses cos λ≥cos β, and the lower bound s>p/.436 follows from cos β≥√3/2. Both endpoints of [p/.436,1.204] give strict >3p; concavity gives the same throughout. Therefore every consecutive radius is strictly below d.

For f=3, both parity triples have unit sides and the same oriented cyclic order. Diameter differences are a fixed center shift plus three rotations of one nonzero difference, nonzero because parallel distinct diameters would fail to cross. Their equal norms force zero shift by uniqueness of the center of this nondegenerate equilateral triple. Hence all active sites have common radius 1/√3. Even a single parity leaves no gap of π. Unless regular, some gap exceeds π/3, so the corresponding active side is >1/√3, hence d>1/√3. The excluded regular hexagon has next chord exactly one and is covered by 1892. This checks the separate case without a small-p assumption.

## First collapse

Strict survival at a center is open under changing the common radius, by moving a strict witness along its own radius. Each feasible circle portion is connected, since all other disks cut out angular intervals shorter than π. If all survive the body has interior; all contributing arcs have positive length, occur in cyclic order, and have no triple junction (an intermediate tight normal in an open semicircle has neither tangent direction feasible; connectedness then rules out a positive arc elsewhere). These facts also hold in the absence of any selected interior sites.

The union of failure radii in [d,1] is closed; if nonempty choose its maximum below one. Approach it by larger radii and extract simultaneous limits of the finitely many junctions. At a given center its two limiting incident junctions cannot coincide, because that common point would give the consecutive triple a circumradius ≥d. Every other equal-radius disk cuts this circle in a short arc containing both limits, hence containing the same shorter connecting interval. It follows that this center still has positive arc, and the argument applies to all centers simultaneously even if many independent failures had been suspected. This contradicts the choice of failure radius. At d every site therefore has at most two active contacts on the radius-d boundary. All t interior sites of K_1 are in K_d and have no d-neighbors in K_1 by 1919. Adding the array bound gives a+2t<n. No monotonicity of individual arc length or equality-case perturbation is assumed.

No further correction required. Internal review only.
