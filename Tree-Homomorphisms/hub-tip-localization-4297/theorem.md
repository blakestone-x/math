# Hub–tip localization in the sparse growing balanced comb

No feasibility or nondomination conclusion. Use the [exact folded LP and growing balanced comb](../folded-boundary-layer-4281/theorem.md); the [critical p=2K positive construction](../critical-balanced-combs-4291/theorem.md) covers a separate family. Source K positive even, p≥2 fixed, h=floor(m/(4K)); put n=ph, E=1+pK(h+1)+2n, with X the shaft hub, Y the balancing-leaf hub, T the p shaft tips.

## Weighted local charge bound

Take any probability weights w_i on folded nonloop cuts i=0,…,r−2, r=(m+1)/2. Extend w to zero outside the cut range and let TV=Σ_i|w_i−w_(i+1)|. Write C_v=Σ_i w_i p_v(i) and B_v=Σ_i w_i P_v(i). In every folded LP certificate,
\[
 \sum_{t\in T} B_t+B_Y-(p-1)B_X+\frac{K}{K+1}n(C_Y-2)
 \ge 2m-4n-O_{K,p}(1+E·TV).
\]
The estimate is simultaneous, with a universal implied constant for fixed K,p.

Proof: for any source edge uv, both directional cut flows are constrained by the endpoint marginals. In particular |P_u(i)−P_v(i)|≤p_u(i)+p_u(i+1) (and similarly for v). Summation by parts, initially using P_u(−1)=0, gives
\[
 |C_u-C_v|≤sum_{i=0}^{r-2}|w_i-w_{i+1}|[p_u(i)+p_u(i+1)].
\]
For each shaft tooth, its disjoint packet consists of the K shaft vertices at consecutive depths (j−1)K+1,…,jK, together with the tooth at depth jK off the shaft. They form a connected subtree with total original degree 2K+2, rooted at the tooth parent. Each within-packet path to the root has length at most K; there are at most K+1 vertices and each degree at most 3. Replacing every C_v in a packet by its root's C changes the summed degree-weighted packet mass by O_K(E TV): each packet edge is used a bounded number of times, distinct packets are vertex-disjoint, and for either relevant level the total marginal over all vertices is at most 2E. Likewise the summed C over the n balancing leaves at Y equals n C_Y+O(E TV) by using their own marginals on the n distinct edges. Let A be the sum of C over all tooth parents. The weighted sum over all source vertices is ≤4E, and nonnegative unused masses may be dropped; hence (2K+2)A+2n C_Y≤4E+O_K(E TV).

At each cut the folded charge inequality is Σ_v(2−d_v)P_v(i)≥2m. Pair every ordinary leaf with its own parent as in 4281. The paired difference P_leaf−P_parent is at most p_leaf(i): it is the difference of the directional flows and the flow having leaf on the lower target level is bounded by p_leaf(i). Tooth and parent marginal sums may be interchanged at averaged cost O(E TV) via the discrepancy bound and the distinct tooth edges. Sum the charge inequality under w to obtain 2m≤A+n C_Y+B_Y+Σ_t B_t−(p−1)B_X+O_K(E TV). Substitute the first bound and use E=(K+2)n+O_{K,p}(1). There is no bounded marginal or smoothness assumption on the certificate.

## Early-window consequence

Let I be any interval of q=q(m)→∞ cuts with maximum b=o(m), and take uniform w on I (TV=2/q). Then B_Y≤2E(2b+1)/(n+1)=o(m) by the degree-weighted prefix identity ∑d_v P_v(i)=2E(2i+1). Dropping the nonpositive term −(p−1)B_X yields
\[
 \frac{1}{m}\sum_{t\in T}B_t+\frac{p}{4(K+1)}(C_Y-2)\ge 2-\frac{p}{K}-o(1).
\]
To justify replacing Kn/[(K+1)m] by p/[4(K+1)], note C_Y≤4E/(n+1)=O(1). Thus if p=2K−1 and the hub's average mass is ≤2+o(1), the sum of tip prefixes is ≥m/K−o(m), pinning a macroscopic endpoint mass to the finite set of actual tips. If all tips instead have B_t=o(m) there, the average hub intensity must be at least 2+4(K+1)/(K(2K−1))−o(1). More generally moves confined to ordinary shaft interiors cannot substitute for both mechanisms. This is separate from the old bound on the largest marginal.

For the uniform weight on all r−1 cuts, TV=2/(r−1), C_Y≤m/(r−1)=2+O(1/m), and |B_Y−B_X|≤O(1) by the uniform averaged edge bound. If J_v denotes the folded random level at vertex v, B_v=m(1−E[J_v]/(r−1)). The inequality then implies Σ_t E[J_t]−(p−2)E[J_X]≤ 4n(r−1)/m+O(1). This auxiliary full-interval moment inequality does not obstruct the natural p≈2K family by itself.

Prior comparison: 4281 controls a global max by a pointwise path-walk estimate; 4287 averages that max obstruction and excludes bounded short-period middle profiles. Here the localization isolates the two precise source mechanisms (balancing hub and finite shaft tips), and allows unbounded individual marginals. The primary LP and finite-threshold statement is Behague–Crudele–Noel–Simbaqueba arXiv:2305.16542v2. No priority or external peer-review claim.
A separate internal audit checked the packet degree count, normalization, and full-interval moment bound. No external peer review.


## Scaling-limit dichotomy

For any sequence of feasible certificates, first average over shaft-permutation automorphisms; the constraints are linear and all tips then have the same law. Let \(F_Y^{(m)}(t)\) be the CDF of the hub's folded level divided by \(m\), and let \(\nu_m\) be the corresponding tip law. Since Y has degree \(n+1\), its marginal probability at any single level is \(O(1/m)\). Linear interpolation gives uniformly Lipschitz CDFs whose subsequential limit \(F_Y\) is continuous with \(F_Y(0)=0\); take a further subsequence with \(\nu_m\) converging weakly to \(\nu\) on \([0,1/2]\).

At fixed \(0<\delta<1/2\) take uniform weight on the first \(q=\lfloor\delta m\rfloor\) cuts. Then \(\operatorname{TV}=2/q\), \(C_Y=(m/q)F_Y^{(m)}((q-1)/m)\to F_Y(\delta)/\delta\), and \(B_Y/m=O(\delta)\). Each tip has \(B_t/m\le \nu_m([0,\delta])\), with limsup at most \(\nu([0,\delta])\) by the closed-set weak convergence inequality. Let \(\delta\) decrease along a sequence attaining the liminf hub slope. The weighted bound yields
\[
p\,\nu(\{0\})+\frac{p}{4(K+1)}
\left(\liminf_{\delta\downarrow0}\frac{F_Y(\delta)}{\delta}-2\right)
\ge 2-\frac{p}{K}.
\]
With hub liminf slope at most 2, each symmetrized tip must therefore have an atom at zero if \(p<2K\); at \(p=2K-1\) this atom is at least \(1/(Kp)\). For the unsymmetrized certificate the assertion concerns total tip mass, not each tip individually.

The atom also propagates along the shaft: if a source vertex is at distance \(d_m\) from the tip and \(d_m/m\to x\), then any corresponding weak limit of its scaled folded level has mass at least \(\nu(\{0\})\) in \([0,x]\). Along an edge the coupled folded levels differ by at most one. For any \(\epsilon>0\), the relatively open tip event \([0,\epsilon)\) has liminf probability at least \(\nu(\{0\})\) and forces the other vertex into the closed interval \([0,x+2\epsilon]\) for sufficiently large \(m\). Use the closed-set weak convergence inequality and then intersect these intervals as \(\epsilon\downarrow0\). A separate internal audit checked normalization and both weak-convergence steps. These are necessary conditions, not constructions or a nondomination result.
