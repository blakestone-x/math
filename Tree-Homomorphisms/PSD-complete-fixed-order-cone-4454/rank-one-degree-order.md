# Complete rank-one PSD signed homomorphism comparison by normalized degree sequences

Dec22. Applies to arbitrary finite graphs of positive edge count with even-edge source, not only trees. Primary BCNS arXiv:2305.16542v2 §6.2 Lemma6.3 credits Leontovich's equal-order necessary degree majorization condition for ordinary graphons. The theorem below is exact in the nonnegative rank-one host class for arbitrary edge counts, and adds sharp odd-degree moment constraints when rank-one kernels may have signed entries. This is a restricted host characterization, not a sufficient condition for unrestricted signed or ordinary graphon domination. It yields quick structural necessary tests and exact path/star outgoing comparisons.

## Theorem

Let H,J have E>0 and m>0 edges, respectively, with E even. Put h_d=number of degree-d vertices in H divided by E; j_d analogous for J divided by m, d≥1. (Isolated vertices contribute no hom-density factors.) Then the signed cross-power comparison t(H,U)^m≥t(J,U)^E holds for every rank-one PSD operator kernel U=g⊗g with arbitrary bounded real-valued g if and only if:

1. For every integer k≥1, Σ_d h_d (d−k)_+ ≥ Σ_d j_d (d−k)_+.
2. For every odd positive degree d, h_d≤j_d.
3. If m odd, the number of degree-d vertices of H is even for every odd positive d.

Testing finitely many k up to maximum degree suffices. Conditions 1–2 are exactly necessary and sufficient for absolute normalized density comparison on all such rank-one PSD kernels; condition3 is solely the sign guard when raising source density to odd m.

For rank-one NONNEGATIVE kernels U=g⊗g with g≥0, condition1 alone is necessary and sufficient for normalized comparison, with no parity restriction on E and m. For same-size trees, this recovers the degree-majorization necessary condition of Leontovich in BCNS Lemma6.3 and gives its exact sufficiency on the rank-one host subclass.

## 1. Nonnegative rank-one criterion

For g≥0, not identically zero, let B_d=E_prob g^d>0 for d≥1, and B_0=1. Graph hom density factors by vertices:
t(H,g⊗g)=∏_v B_(deg v),
so log normalized density is Σ_d h_d log B_d, analogously for J. The sequence l_d=log B_d is convex by Hölder, l_0=0. For integer d≥0 it has exact discrete decomposition
l_d=d l_1+Σ_(k=1)^(d−1) (d−k)[l_(k+1)−2l_k+l_(k−1)].
All second differences nonnegative, and Σ_d d h_d=Σ_d d j_d=2 by handshaking. Thus condition1 implies normalized logarithmic comparison for every g≥0. The identically zero g yields zero density for both nonempty-edge graphs.

Conversely for any integer k≥1 take g_R equal to R>1 on probability R^(−k), and 1 elsewhere. Then l_d/log R→(d−k)_+ as R→∞. Any violation of condition1 eventually yields strict reverse normalized density under this nonnegative rank-one host. Hence criterion exact. The finite stop-loss inequalities for integer k are also equivalent to weighted convex-order inequalities on all degree values after accounting for identical normalized first moments and the harmless degree-zero mass. No novel claim for ordinary equal-order majorization theorem itself.

## 2. Signed rank-one absolute comparison

For real g not identically zero, use B_d=E|g|^d>0, and M_d=E g^d. For even d, M_d=B_d. For odd d set r_d=|M_d|/B_d∈[0,1]. Absolute normalized density factors as
|t(H,g⊗g)|^(1/E) = (∏_d B_d^(h_d)) (∏_(d odd) r_d^(h_d)).
The analogous identity holds for J. Interpret zero to power0 as 1 because the absent factor is omitted. Condition1 compares the first positive products by §1. Condition2 compares the second products in the appropriate direction, since r_d∈[0,1] and h_d≤j_d. Thus absolute normalized comparison holds for every bounded real g; zeros cause no difficulty. Necessity of condition1 already tested by positive g.

To prove necessity of condition2, fix an odd d where h_d>j_d. Take two distinct positive amplitudes u<v, and let g take +u with probability p, −v otherwise. At p*=v^d/(u^d+v^d), M_d=0. Every other odd M_k for k≠d is nonzero there, because vanishing would require ratio p*/(1−p*)=(v/u)^k, impossible for distinct k. All even moments positive. Vary p near p* so M_d has arbitrarily small nonzero magnitude, with all other absolute moments bounded above/below by positive constants. Then ratio of normalized absolute source/target densities is a bounded positive factor times |M_d|^(h_d−j_d), tending to zero. This strictly violates absolute comparison. Any cross-power comparison with even E implies the corresponding absolute comparison (if m odd source negative is already a violation), proving necessity of condition2 as well.

## 3. Odd target exponent sign guard

When E and m even, both cross-powers always nonnegative and (1)–(2) give the required comparison exactly.

When E even,m odd, comparison additionally forces t(H,g⊗g)≥0 for every g. This holds iff every odd degree has even multiplicity in H. Sufficiency follows directly from the product factorization with even degree moments positive. For necessity, if an odd-degree count is odd, choose signs of all odd degree moments occurring in H so exactly one such odd-count class is negative and all others positive. This pattern is attainable. Let d_1,...,d_s be distinct odd degrees in H. Choose s positive magnitudes a_1,...,a_s for which matrix (a_j^(d_i)) is invertible (distinct monomial functions are linearly independent, so select evaluation points inductively). Give magnitude a_j equal probability1/s, and at each choose conditional sign expectation η_j in (−1,1). The odd moments are s^(−1)Σ_j a_j^(d_i) η_j. By invertibility, any desired sufficiently small real vector of odd moments is achieved, with η_j in (−1,1). In particular desired sign pattern nonzero. All even moments positive. Then source density negative, contradicting nonnegative right-hand t(J)^E. This proves condition3 exact.

All nonnegative and signed rank-one counterexamples are finite-step and PSD. Positive rescale makes |U|≤1 if required, without changing cross-power comparison.

## 4. Exact star/path outgoing classes for even-edge sources

For even star S_E, normalized leaf count h_1=1. Every nonstar tree J has at least two internal vertices and hence #leaves≤m−1<m, so j_1<1. Condition2 excludes every nonstar target already using rank-one PSD hosts. For star target S_m with m≤E, general symmetric kernel f=Ae gives t(S_E)=E|f|^E≥|E f^m|^(E/m) by L^p monotonicity, so domination holds on all signed hosts. Larger m excluded by standard one-block size test. Thus exact unrestricted signed and PSD outward order of even stars is all smaller or equal stars only. (This is an alternate shorter argument than the general missing-path-endpoints theorem.)

For even path P_E, every source degree≤2, so left stop-loss at k=2 zero. Any nonpath tree J has branching vertex degree≥3, giving strictly positive right excess; condition1 excludes it under nonnegative rank-one PSD hosts already. For path targets P_m with m≤E, self-adjoint spectral moment monotonicity gives t(P_E)^(1/E)≥|t(P_m)|^(1/m) because E even. Larger m excluded by size test. Thus exact outgoing comparison of even paths is all smaller or equal paths on both host domains. Odd-edge sources are strict-minimal under unrestricted signed relation by prior theorem; no unrestricted odd-source PSD-only claim here.

For arbitrary positive tree source H (even E, internal degrees necessarily even if it dominates P1/P2 but not for all other targets), the rank-one conditions impose especially strong leaf-density constraint L_H/E≤L_J/m. For trees k=2 in condition1 is (L_H−2)/E≥(L_J−2)/m by handshaking, so
0≤L_J/m−L_H/E≤2/m−2/E.
This can prune candidate cross-size comparisons sharply. It remains only a necessary constraint outside rank-one class; the full local polynomial dual handles arbitrary signed hosts.

Prior references and scope: BCNS Theorem1.1/§6.2, Leontovich degree majorization, ordinary convex Hölder and rank-one product identity. No matching exact cross-size signed-rank-one criterion found in targeted literature search Dec22; novelty provisional. Independent internal cold audit passed. No GitHub edits.


## 5. Full parity extension for PSD rank-one hosts

The theorem admits exact extension to arbitrary positive edge counts E,m. Conditions 1–2 are always necessary and sufficient for the absolute comparison. They are always necessary for the actual signed cross-power comparison even when E odd: apply any absolute counterexample to its tensor square, itself a rank-one PSD kernel (g(x)g(x') is the new single-vector function), which squares every graph density and yields strict failure with both target/source positive. Sufficiency of the absolute criteria for absolute comparison was parity independent throughout.

For the actual cross comparison the remaining exact guards are:
* If m even: no additional sign guard, regardless of E, because left source cross-power nonnegative and if E odd with negative target the inequality automatic.
* If m odd and E even: source must have nonnegative density on every rank-one PSD host, equivalently every odd-degree multiplicity of H even, as already proved.
* If both m,E odd: either every odd-degree multiplicity of H is even, OR the normalized positive degree counts satisfy h_d=j_d for all d≥1.

Proof of the last alternative. If source always nonnegative, a negative target causes automatic comparison and a nonnegative target covered by absolute conditions. If h=j, the two cross-products are identical since m times each source degree multiplicity equals E times target degree multiplicity, even incorporating signs. Conversely assume comparison holds and some rank-one PSD host has negative source density (possible precisely when some odd multiplicity count odd). Realize such host on finitely many strictly positive probability atoms by §3 sign construction, with at least two atoms. In an open neighborhood of this atom value/weight vector, source density remains strictly negative. Since both cross exponents odd, comparison forces target density also negative there and absolute normalized order reversed; however absolute comparison is necessary as above, hence cross-powers agree exactly throughout that open neighborhood. For a fixed atom count, cross-powers are polynomials in real atom values and real weights (last atom weight set to 1 minus sum of others). Equality on the nonempty open neighborhood implies polynomial identity for all these variables. Extend to positive two-atom hosts by setting extra weights0 (and arbitrary extra values). The heavy-tail nonnegative tests from §1 now give equality of all stop-loss functions. Their discrete second differences recover every normalized positive degree count for d≥2, and normalized sum of degrees2 recovers degree1. Thus h_d=j_d as claimed.

Consequently rank-one PSD outgoing comparison is fully classified for ALL graph pairs by explicit degree counts and these parity guards, not just even-source pairs.

## 6. Exact PSD path and star extremal families (all sizes)

For PSD operator hosts, every path P_E, including odd E, dominates every path P_m with m≤E by positive spectral probability moment monotonicity. Any nonpath tree target violates stop-loss at k=2 and therefore cannot be dominated by source path under PSD-only hosts of any parity. Larger path m excluded by block size test. Thus PSD outgoing order of paths is exactly edge-count order, unlike unrestricted signed where odd-edge paths strict-minimal.

For odd star S_E with E≥3, any target star S_m with smaller edge count m<E has no degree-E vertex. The source has a degree-E odd vertex, so condition2 fails; PSD rank-one tensor-square witness excludes comparison. Larger target excluded by size condition. Nonstar targets excluded by two-missing-path-endpoints obstruction (now valid odd source via tensor square); alternatively their leaf ratio j_1<1=h_1 already violates condition2. The one-edge star P_1 has no smaller nonempty-edge target and same leaf-ratio obstruction to nonstar. Thus every odd star is strict-minimal EVEN under PSD-only signed host restriction. Even star outgoing classes remain precisely stars with smaller/equal edge counts. Under unrestricted signed the earlier odd-edge minimality theorem agrees.
