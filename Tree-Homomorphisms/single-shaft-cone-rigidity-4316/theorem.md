# Exact low-level cone rigidity for a single macroscopic shaft

Fix integer \(K\ge1\). Use the two-shaft comb of [4312](../balanced-comb-nondomination-4303/mesoscopic-shorter-shaft.md), with odd target edge count \(m\), source edge count \(E\), short shaft length \(s=o(m)\), and \(E/m\to1\). Denote the long length by \(L\), so \(L/m\to\ell=K/(K+2)\). Suppose this sequence has folded forest-LP certificates of path domination. In every subsequential weak limit of the long shaft paths, measured in distance and level units \(1/m\) and parameterized from shaft hub to tip on \([0,\ell]\), write \(\gamma\) for the limiting random path, \(A=\gamma(0)\) and \(B=\gamma(\ell)\). Then almost surely simultaneously for all \(x\),
\[
 \min\{\gamma(x),\ell/2\}=\min\{A+x,\ B+\ell-x,\ \ell/2\}.
\]
Thus no extra interior visits below \(\ell/2\) can occur: these bands are traversed by exactly the minimal-distance endpoint ramps. In particular for \(K\ge3\) the probability of a (compressed) one-reversal valley tends to zero, and for \(K\ge4\) at least \(1/(K+1)-o(1)\) of long shaft walks must make two or more genuine reversals. This improves the \(K\ge7\) one-reflection obstruction of [4314](../one-reflection-obstruction-4314/theorem.md) in this comb regime, includes bounded short shaft length, and describes all possible subsequential path profiles, not merely one-turn candidates. It does not establish overall nondomination.

## Limit occupancy and weighted charge

By the exact folded certificate of [4281](../folded-boundary-layer-4281/theorem.md) and the forest criterion of [Behague–Crudele–Noel–Simbaqueba, Theorem 2.15](https://arxiv.org/html/2305.16542v2), level \(0\) has expected degree load \(2E/m\), all positive levels have \(4E/m\), and top-loop traversal count over the whole tree has expectation \(E/m\). The paths interpolated over \([0,\ell]\) are uniformly bounded and Lipschitz with constant \(L/(m\ell)\to1\), so their laws are relatively compact in the uniform topology. Every limiting path is 1-Lipschitz. Denote the CDFs of \(A,B\) by \(F,G\). The balancing hub's folded level and the short tip's level both have limit \(A\), by their \(o(m)\) distance from the shaft hub. Also \(F\) is continuous and has no endpoint atom, since each hub-level marginal is \(O_K(1/m)\) by its degree and the degree budget.

Put \(\beta=1/(K+2)\), \(d=2+2/K\), \(\alpha=2\beta/d\), \(C=4/d=2-4\beta+2\alpha\). In units \(1/m\) for degrees, the long shaft and its teeth have limiting occupancy measure \(d\,\mathbb E\int_0^\ell\delta_{\gamma(x)}\,dx\). To see this, use a continuous test function. Consecutive positions in a block of \(K\) steps and each pendant tooth differ in scaled level by \(O_K(1/m)\); to uniform \(o(1)\) after normalizing degrees, replace all test values in each block by the value at its root. The ordinary path sites give weight \(2\) per position and each tooth contributes a further \(2\) (one at its parent and one at itself), so each interior block gives weight \(2K+2\), with \(O_K(1)\) total unnormalized endpoint corrections. The resulting Riemann integral converges by uniform continuity and weak path convergence. The enlarged hub star contributes \(2\beta\) times the law of \(A\); the short shaft contributes \(o(1)\). These account for the whole tree, so for \(0<t<1/2\),
\[
 \mathbb E\,|\{x:\gamma(x)\le t\}|+\alpha F(t)=Ct .
\tag{1}
\]
Passing from continuous tests to (1) is valid because the total measure has constant density 4, hence neither nonnegative component has atoms. Here and below vertical bars mean interval Lebesgue measure.

Independently the weighted packet charge bound in [4297](../hub-tip-localization-4297/theorem.md), with the general unequal-shaft reduction [4308](../balanced-comb-nondomination-4303/unequal-shafts.md), gives
\[
 \int_0^t(F(u)+G(u))\,du+\alpha F(t)\ \ge\ Ct
 \qquad(0<t<1/2).
\tag{2}
\]
Indeed apply the bound with uniform weights on the first \(\lfloor tm\rfloor\) cuts; the residual signed tip charge is the sum of the short and long tip integrals, since the two hub terms cancel in the limit. This use is the derivation of (1) in the 4312 proof, and does not require the short shaft-size hypothesis used later in that paper.

For \(0<t<\ell/2\), the two cones imply pathwise
\[
 1_{\{\gamma(x)\le t\}}\ge 1_{\{A+x\le t\}}+1_{\{B+\ell-x\le t\}},
\]
because the two right sets are disjoint and Lipschitz continuity gives arrival. The expectation of the integrated right side is \(\int_0^t(F+G)\) by the layer-cake identity. Combining with (1)–(2) forces exactly zero expected excess. For every rational \(t<\ell/2\) the excess integral is zero almost surely, hence on one full-probability event this holds at all such thresholds. Put \(\eta(x)=\min\{A+x,B+\ell-x\}\). Always \(\gamma(x)\le\eta(x)\). If \(\gamma(x)<\min\{\eta(x),\ell/2\}\) at an interior point, a rational \(t\) strictly between the two numbers gives a positive-length excess interval by continuity. At the physical endpoints the strict inequality is impossible as well. Thus \(\gamma(x)\ge\min\{\eta(x),\ell/2\}\) everywhere, proving the clipped identity.

## One-turn consequences

Every compressed walk loses only top-loop stays, of expected number \(O(1)\). With probability \(1-o(1)\) their number is at most \(\sqrt m\). On this high-probability event a uniform limit of one-turn valley paths is a union of a line of slope \(-1\) and a line of slope \(+1\), parameterized on \([0,\ell]\); compressing the stays changes the normalized time by \(o(1)\), and the turn positions have a convergent subsequence. If \(\ell>1/2\) each leg is nonzero, since one monotone flank has length at most \(1/2\). An interior strict valley below \(\ell/2\) is impossible by the clipped identity (its value would be strictly less than both endpoint levels). If its vertex lies at or above \(\ell/2\), the sum of the two flank lengths is at most \(2(1/2-\ell/2)=1-\ell<\ell\), impossible. If the valley event had probability bounded away from zero, restricting the laws to that event and passing to a weak subsequence would give positive limiting mass on these forbidden limit paths. This proves the vanishing claim.

For \(\ell>2/3\), choose \(\ell_0\in(2/3,\ell)\) and a positive-length closed band \(I\subset(1-\ell_0,\ell_0/2)\). Every compressed one-turn peak of moving length at least \(\ell_0m\) has its two endpoints below \(mI\) and the peak above \(mI\): with peak level \(v\), endpoint levels \(a,b\), the length is \(2v-a-b\), \(v\le(m-1)/2\), and \(a,b\ge0\). Thus it double-traverses this common band. As in 4314, the site's periodic degree contribution and its attached teeth use at least \(2d\,m|I|-O_K(1)\) degree budget, while average total available is \(4(E/m)(m|I|+O(1))\). The peak probability is at most \(2/d+o(1)=K/(K+1)+o(1)\); insufficient moving length has probability \(o(1)\) and a monotone walk is too short. Thus the improvement holds when \(K\ge5\). At the remaining endpoint \(K=4\), see below. This is specific to the equality-scale near-single comb; other trees and larger edge ratios are not claimed.


## The endpoint \(K=4\)

Here \(\ell=2/3\). Take any subsequential weak limit of the subprobability measure of interpolated compressed-peak paths whose deleted stays are at most \(\sqrt m\). The uniform limits are exact unit-speed peaks, since the total deleted time is \(o(1)\). They have endpoint levels \(A,B\le 1-\ell=\ell/2\), and height \(V=(\ell+A+B)/2\). The subprobability path law is dominated by a weak limit of the full path laws (test nonnegative continuous functions), hence it has no hub atom at \(A=0\). So \(V>\ell/2\) almost everywhere for this subprobability law.

For any fixed \(\delta>0\) small enough, all finite paths in the restricted event with peak height \(V_m>\ell/2+2\delta\) have both endpoint levels at most \(\ell/2+o(1)<\ell/2+\delta\). Such paths traverse the entire band \((\ell/2+\delta,\ell/2+2\delta)\) twice. The same degree budget gives their probability at most \(K/(K+1)+o(1)\). The maximum is continuous in uniform path topology; Portmanteau bounds the limiting mass of the open event \(V>\ell/2+2\delta\) by \(K/(K+1)\). Send \(\delta\downarrow0\): this recovers all limiting peak mass, so total one-reversal peak probability is at most \(K/(K+1)+o(1)\) as claimed. Together with the vanishing valley case this extends the bound to every \(K\ge4\).

The uniform path limit, exact low-level occupancy identity, valley exclusion and the spacing-four endpoint passed independent internal audit. These are necessary conditions, not nondomination.