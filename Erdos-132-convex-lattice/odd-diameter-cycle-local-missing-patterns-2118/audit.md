# Independent internal referee for 2118

**Verdict: PASS**, restricted to labelled missing-join patterns of strictly convex odd polygons with the full diameter cycle as in the theorem. No authorship contribution by this reviewer. Internal mathematical check, not external peer review, formal verification or historical-priority certification.

Checked SHA-256 identities:

- theorem.md cbad36e72fbe5d681917150faee04b3d1f419ca0d984d5470d91346f0004a5c1
- verify.py 408a69b54cd8950b84bc400e6c97b99d24801ab8cfa4b4b4c36a76c74e9d62b2
- replay.txt d03290f05ac06f502fc5d9a9d6db2a1e5ecf9c3542f644f017985b6ec56c4b65
- concatenation in that order a0548666982bfb48fb88bba093a2ea2422fea3373f9fd3f337fedba79629df53

Cold Python 3 isolated replay matched exactly. Public dependency readback: 2112 theorem 8a099119a4cc71562e8d928ddb429267adc6544bde430fa227e18b750b338d78; 1549 theorem 9f06e2fb8a229b3e818977476a2b76ac779a602f7a8d0e032fbd5993b3d7ab21.

## Mathematical check

* Global versus local quantifiers. 2112 §§1–2 take exactly the same indices and strict inequalities after rescaling. Its necessity uses exact closing residuals, not regular perturbations; the increments have strictly positive adjusted angle loss summing to pi, so only one odd gap would put the residuals in an open semicircle. 1549's traversal applies here: nonadjacent diameters cross, forcing step m; smaller than step m−1 cannot be second by the noncrossing quadrilateral argument. The candidates are exactly those h chords, including h=5, when there is no further nondiameter class. Full M thus cannot occur. No external sites are allowed by these imports. The desired converse is existence arbitrarily near regularity, not that every realizing polygon lies there.
* Combinatorial equivalence. The whole sum of gaps is odd. Three cyclically consecutive odd starts have forward differences made from 1, 1 and an odd positive remainder of odd gaps respectively. For each odd difference t the root angle is pi(1−t/h); these three positive angles are each below pi and their sum is 2pi. The roots strictly contain zero in their triangle. If just one odd gap occurs, dropping that one leaves even increments lifting in one direction with total span below pi. This includes one selected vertex.
* Differential check independent of angle elimination. At q^j, vary unit edge E_j by i q^j y_j, fixing y_0=0. This already imposes cyclic turning, because angle variations are y_(j−1)−y_j with cyclic indices. Differentiating the squared norm of the three-edge sum gives K(y_(j+1)−y_(j−1)), where K=2(sin(2pi/h)−sin(pi/h))>0. This difference operator has only constants in its kernel, hence reaches exactly the zero-sum subspace. The q-weighted sum is K(q^−1−q) times the edge moment sum q^j y_j; this is precisely linearized planar closure up to a nonzero complex factor. Thus the manuscript's three real linear constraints are correct. The cyclic angle-coordinate map on all independent angles is invertible as well: its alternating kernel vanishes for odd h. The derivative in u,v,w is nonsingular since two different roots cannot be equal or antipodal and the common shift is visible in the total sum.
* The IFT uses actual squared chord coordinates. The strictly surrounding triple gives positive first derivatives of v and w, and all other missing values lose exactly t² in those coordinates, not up to an unknown quadratic error. The constraint sum of angles equal to pi closes the cyclic seam of the step directions, and planar closure gives the vertices. The strict finite orientation and length gaps at regularity survive for sufficiently small t, for each fixed h and M. Since the complement is nonempty the common unbroken value is attained. This neither prescribes arbitrary deficit magnitudes nor asserts a global parametrization.
* Counting. For nonempty failing subsets, a closed semicircle can be opened as no two roots are antipodal. A unique gap exceeds a half turn, so the first root and any subset of the next m roots code exactly one failing subset. At size r the excluded count is h binom(m,r−1); the empty and full exclusions are separate. The claimed labelled total follows without dividing by symmetries.

## Independent diagnostics

The attached independent.py differentiates each squared three-edge sum formally over integer Laurent coefficients modulo z^h−1 and checks the moment multiplier. It also seeds every positively oriented or negatively oriented surrounding triangle by signed areas, takes upward closure by a Boolean subset transform, and compares against gap parity and the exact count at every cardinality for odd h from 5 to 19. See independent.txt. These finite tests check indexing and algebra only.

Signed: Discovery lane, independent internal referee, 2026-12-13 UTC.
