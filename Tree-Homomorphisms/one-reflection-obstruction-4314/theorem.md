# One-reflection packets cannot cover a sufficiently long comb shaft

Let \(m\to\infty\) through odd integers. Let \(H_m\) be a tree with \(E_m\) edges, \(E_m/m\to e<\infty\). Suppose it has a distinguished path of length \(L_m\), with \(L_m/m\to\ell>3/4\), and along this path a pendant tooth at every \(K\)-th site apart from \(O_K(1)\) possible exceptional sites at the ends, for a fixed positive integer \(K\). Here a tooth is a distinct degree-one vertex off the distinguished path. Other vertices and edges are allowed.

Assume \(H_m\) dominates the \(m\)-edge path, so a forest-LP certificate exists. Reflect and fold the target as in [4281](../folded-boundary-layer-4281/theorem.md). Sample a folded homomorphism from the certificate. Delete steps that stay at the folded top level from its walk along the distinguished path. A genuine reversal is a change between \(+1\) and \(-1\) among the remaining steps.

Then in every such certificate the probability of at least two genuine reversals is at least
\[
 \max\!\left\{0,\,1-\frac{eK}{K+1}\right\}-o(1).
\]
In particular, if a two-shaft near-equal balanced comb has one short shaft \(s=o(m)\), then its long shaft has \(\ell=K/(K+2)\). For fixed \(K\ge7\), at least \(1/(K+1)-o(1)\) of its sampled long-shaft walks must reverse at least twice. The short shaft may be bounded. This rules out certificates supported on paths with at most one genuine long-shaft reflection even when the short shaft falls below the current unconditional mesoscopic result. It is not an unrestricted nondomination theorem.

## Proof

The exact forest LP of [Behague–Crudele–Noel–Simbaqueba, Theorem 2.15](https://arxiv.org/html/2305.16542v2) plus reflection averaging supplies a folded probability law. Every nonloop folded edge has mean load \(2E_m/m\); the central folded loop has mean load \(E_m/m\). At each folded level \(j\) away from 0, the expected sum of the source degrees of all vertices mapped there is \(4E_m/m\), as in [4281](../folded-boundary-layer-4281/theorem.md). The expected number of top stays along the distinguished path is at most \(E_m/m=O(1)\), since every such stay uses the folded loop.

Fix \(\ell_0\in(3/4,\min\{\ell,1\})\). Discard walks whose moving length is smaller than \(\ell_0m\); their probability is \(O(1/m)\) by Markov. Write \(R_m=(m-1)/2\) for the largest folded level. Any remaining walk with at most one genuine reversal must have exactly one reversal for large \(m\), since a path with no reversal has moving length at most \(R_m\). Denote by \(l\ge \ell_0m\) the moving length and by \(a,b\) its endpoint levels.
- If the walk has a peak \(v\), \(l=2v-a-b\). Thus \(a,b\le 2R_m-l\) and \(v\ge l/2\).
- If it has a valley \(v\), \(l=a+b-2v\). Thus \(a,b\ge l-R_m\) and \(v\le R_m-l/2\).

Choose a fixed closed interval \(I=[u,w]\) strictly inside \((1-\ell_0,\ell_0-1/2)\), which is nonempty because \(\ell_0>3/4\). All endpoint levels of a peak lie below \(mu\), and its peak is above \(mw\) since \(\ell_0/2>\ell_0-1/2\). All endpoint levels of a valley lie above \(mw\), and its valley is below \(mu\) since \((1-\ell_0)/2<1-\ell_0\). So each walk in question makes two full flank traversals of \(mI\). They are disjoint contiguous segments of original shaft sites: any omitted stays occur at the folded top, strictly outside \(mI\). Each traverse contributes at least \(2m|I|-O(1)\) original degree from the path sites themselves. On each traverse there are at least \(m|I|/K-O_K(1)\) tooth-parent sites whose image is at distance at least one from the two interval boundaries. Their teeth also lie in \(mI\), because a tooth's image is at most one level from its parent's. At each such site count an additional one degree from the tooth parent and one degree from its tooth. Thus the two traversals together contribute at least \(2(2+2/K)m|I|-O_K(1)\) source degrees mapped into \(mI\).

The aggregate expected degree load in \(mI\) from the entire tree is \(4(E_m/m)(m|I|+O(1))\). Dividing by the preceding lower bound shows that the probability of the good-length, one-reversal event is at most \(2e/(2+2/K)+o(1)=eK/(K+1)+o(1)\). Adding the discarded probability proves the claim.

The argument works with any moving-length cutoff of the form \(\ell_0 m\) with \(3/4<\ell_0<\min\{\ell,1\}\). More generally, it applies if every shaft segment of a fixed positive macroscopic length contains at least \(\rho\) times its length minus \(o(m)\) distinct tooth parents, with \(e/(1+\rho)\) in place of \(eK/(K+1)\). The existing [mesoscopic nondomination bound](../balanced-comb-nondomination-4303/mesoscopic-shorter-shaft.md) remains stronger where it applies. This necessary condition controls the support of any hypothetical certificate without a lower bound on the short shaft. A separate internal audit checked the folded degree budget, the two peak and valley traversals, and the periodic site count.


## Finite-margin strengthening

The same argument requires only \(\Delta_m=\min\{L_m-3R_m/2,R_m/4\}\to\infty\), not a fixed positive gap of \(L_m/m\) above \(3/4\). Indeed, discard walks with fewer than \(l_0=3R_m/2+\Delta_m/2\) moving steps; they have deleted at least \(\Delta_m/2\) loop steps and hence probability at most \(2E_m/(m\Delta_m)\). The integer band between \(2R_m-l_0\) and \(l_0-R_m\), omitting two levels at each end, has \(\Delta_m+O(1)\) levels and is strictly inside \((0,R_m)\). For a peak, its height is at least \(l_0/2\ge l_0-R_m\), since \(l_0\le 2R_m\); for a valley the opposite bound holds. Thus the same two traversals consume \(2(2+2/K)\Delta_m-O_K(1)\) degrees, out of a total expected budget \(4(E_m/m)(\Delta_m+O(1))\). Uniformly for \(E_m/m=O(1)\), the probability of at least two genuine reversals is at least
\[
 1-\frac{(E_m/m)K}{K+1}-O_K(1/\Delta_m),
\]
or zero if this lower bound is negative. This includes walks whose shaft length exceeds \(3m/4\) by an unbounded but sublinear amount. The earlier statement with fixed \(\ell>3/4\) is a corollary.


The finite-margin improvement uses the same independent degree check on a band of length \(\Delta_m+O(1)\). The theorem is a support obstruction for a hypothetical certificate, not a claim of nondomination.