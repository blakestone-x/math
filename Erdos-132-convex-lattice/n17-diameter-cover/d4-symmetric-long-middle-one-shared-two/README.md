# Long-middle b>a: the one-shared two-novel support is impossible

**Theorem.** In the degree-four symmetric short-arc chamber (a,b,a), 0<a<b and δ=2a+b<π/3, there is no true crossing revealing exactly two distinct novel lengths in which exactly one novel length appears in both endpoint-anchor lists. This excludes those seven-point supports themselves. Combined with the [separate disjoint exclusion](../d4-symmetric-long-middle-disjoint-two/README.md), an exactly-two-novel true crossing in this chamber must reveal **both** novel labels on **both** endpoint lists. The latter subclass is not excluded here.

Use the immutable [long-middle label ledger](../d4-symmetric-long-middle/README.md). The new JavaScript verifier regenerates it with its exact affine projection, contraction, shared-span/radius, reflection, triangle, and rotor tests. A true crossing endpoint cannot be all-old. Also strict monotonicity makes one-shared equivalent to three total novel occurrences, one list having exactly one, the other exactly two. The regenerated counts are 17,16,11 by zero, one and two contacts, respectively, with radius sign counted separately. Label A,B,C,D means a,b,a+b,δ; U is unit; N1<N2 are the two novel labels. Number the radius rows 0–43 in the deterministic order of the verifier's filtered ledger. Normalize each geometry so P is the one-novel endpoint, reflecting and swapping lists and radius sign when necessary.

## 1. An exact boundary reduction at a<=1/200

The affine verifier also regenerates the one-shared ledger with the extra nonstrict constraint x=a/δ<=1/5. It leaves only IDs 32,35–43. This applies whenever a<=1/200: without contacts, the three novel occurrences leave at least one anchor with two known nonunit incidences, so 1=PQ<=PA_i+QA_i<2δ; with a contact there is at least one known old nonunit incidence preceding its unit tag and contraction gives π/3<2δ. In either case δ>1/2.

In each of these ten rows, P has p2=D,p3=U in near-to-far order, and p0>=b, the latter being immediate if p0=B or C, or following from its next label C and first gap a. Thus δ>U−a and b>U−3a by terminal contraction, where U=π/3 as an angle. The other endpoint's possibilities are separated below, except row 32, handled globally in §3.

* Since P lies below the first ray but in the positive lens of the star, |arg P|<π/2−δ, hence cos(arg P)>sinδ>.86 for a<=.005. (For the numerical bound use sin(π/3−a)≥(sqrt(3)/2)(1−a²/2)−a/2>.86.) If r_P=|OP|, its near square is 1+r_P²−2r_P cos(arg P). By 0<r_P<1 and p0>=b, this gives r_P<(1−S_b)/(2sinδ−1)<1/24: the numerator is less than 2(U−b)<6a<=.03. Here S_t=2−2cos t. The unit crossing forces r_Q≥1−r_P>23/24. This eliminates the five equal- or incorrectly ordered-radius rows 35,36,37,38,42.
* In rows 39,40,41,43 the Q near tag is B or precedes B across the first gap a, hence is at least b−a>U−4a>1 radian. Its length is greater than 2sin(1/2)> .95. But the true Q lies between the last ray δ and π/2 and has r_Q>23/24, so QA3<=1−r_Q+ell_(π/2−δ)<1/24+π/6+a<.58. Contradiction. The exact label and radius conditions used in both bullets are asserted on the regenerated ledger.

No restriction away from the other two boundary faces (b=a and δ=π/3) was used here.

## 2. Directed geometry on the remaining compact interval

The remaining 43 rows are all covered on a>=1/200; the small-a part was already excluded for all those rows. Use O=0, A_0=(1,0) and unit-circle anchors A_i at offsets 0,a,a+b,δ. If P's three known anchors are X,Y,Z, with squared labels r,s,t, set u=Y−X, v=Z−X. Then
    D_P=2 det(u,v),
    P* = D_P P = ((r−s)v_y−(r−t)u_y, u_x(r−t)−v_x(r−s)).
This follows by subtraction, since the three anchor norms are identical. Check the first original incidence in cleared form. P is then enclosed by dividing the two numerator intervals only if D_P is separated from zero; otherwise subdivide.

The two known Q anchors are X',Y', with squares r',s'. Use also PQ=1. Subtraction gives
    2(Y'−X')·Q = r'−s',
    2(P−X')·Q = r'+|P|²−2.
The actual determinant cannot vanish, since every support point is an exposed diameter endpoint and thus no three of them are collinear. Enclose the numerator Q* and denominator D_Q before any interval division. Test the Q radius and one Q known incidence in homogeneous form, and equality of the shared novel incidence between the two endpoints (at their possibly different anchor slots). After D_Q separates from zero, check side, radius case, and novel squared order; no division by an interval containing zero is made. Any box not settled by these constraints is bisected, and an unresolved depth/work limit throws. The solver can retain unphysical phases but never drop a valid one unless a necessary condition fails.

Start with the closed rational rectangle a∈[.005,.35], b∈[0,1.05], requiring δ>1/2 as proved above, a<b, δ<π/3. At any point where the regenerated projection forbids x<=1/5 one can also require 5a>δ. Old incidence differences across one or more slots impose strict contraction, independently of unknown labels. All these checks are performed with outward interval bounds. For unit angle the code uses only 157/150<π/3<22/21; thus the compact proof does not depend on using decimal approximations of π or on removing arbitrarily small neighborhoods of equality boundaries. The trigonometric routine uses fixed point denominator 10^15, odd/even alternating Taylor bounds and monotone endpoint enclosures for sine/cosine at angles in [0,1.05]. All 43 compact root boxes close, with individual counts and depths in the exact receipt.

## 3. Global algebraic exclusion of boundary row 32

After normalization this residual is P=(C,N2,D,U), Q=(A,N1,N2,U), r_P<r_Q. The shared N2 is at A1 for both endpoints. Put x=tan(a/2), y=tan(δ/2), z=(y−x)/(1+xy). The tangent half-angle coordinates of A0,A1,A2,A3 correspond to 0,x,z,y, and the squared chord function is 4t²/(1+t²). Recover P rationally using its known distances to A0,A2,A3; recover Q rationally using QA0=1, QA3=ell_a and PQ=1 and the above two-vector subtraction. All divisions are by nonzero expressions on an actual support: the anchor triple is strictly convex, and P,A0,A3 are three distinct strict convex diameter endpoints. The other tangent denominators are positive.

The exact Python/SymPy verifier forms the three numerator polynomials from the first original squared P incidence, QA0²=1, and equal squares PA1²=QA1². Their total degrees are 12,26,28. Eliminate y between the first and each of the other two. The exact gcd of the two resulting univariate resultants, up to nonzero scalar, is
    x^60 (x²+1)^26 (3x²−1)^8.
Any common finite root of the original polynomials makes both specialized Sylvester determinants vanish (whether or not their leading coefficients remain nonzero). But 0<a<π/3 gives 0<x<1/sqrt(3), so the displayed gcd cannot vanish. This kills the whole row, even if the real phase tends toward a=0 or δ=π/3.

## Replay and scope

Run both the standalone JavaScript checker (exact rational ledger, small-a hypotheses and 43 compact certified support covers) and the standalone Python/SymPy algebra checker (global row 32) against their receipts. Each uses only the inputs in the manuscript and code. No hidden palette hypothesis, support enlargement, or ambient point-set scan is used. Together with the separate disjoint packet, only 31 radius-tagged exactly-two-novel rows remain in this chamber (15,8,8 by contact count), all with both labels seen on both endpoint lists.
