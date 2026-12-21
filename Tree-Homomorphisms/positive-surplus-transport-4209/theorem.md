# Positive-surplus transport halves the quadratic even-path domination threshold

Let \(m\ge3\) be odd and let \(H\) be a tree with \(E\) edges and \(L\) leaves. If \(E\ge4m^2-6m\), then
\[
 t(H,G)^m\ge t(P_{m+1},G)^E
\]
for every finite nonempty host graph \(G\). This improves the prior \(8m^2-18m\) sufficient threshold for [Behague–Crudele–Noel–Simbaqueba, Conjecture 8.1](https://arxiv.org/html/2305.16542v2#S8), proved qualitatively in [4100](../large-trees-even-path-domination-4100/theorem.md) and quadratically in [4105](../quadratic-even-path-threshold-4105/theorem.md). The universal linear threshold remains open. The high-leaf case now follows already from \(L\ge m+1\) and \(E\ge m(m+1)/2\), without any source bipartition imbalance.

## Mixed transport on the two target parity chains

Use the same Kopparty–Rossman certificate as in Lemma 2.6 of the original paper and 4105. The expected source edge load is to be \(E/m\) on every target edge; the expected degree surplus (the sum of source weights \(\deg_H(v)-2\) mapped to a target vertex) must be nonnegative at interiors and at least \(-E/m\) at endpoints.

Let \(a=(m-1)/2\). Send negative charge toward each same-parity endpoint along successive distance-two links. For an interior odd site \(i=2j-1\), direct its link right two positions with coefficient \(c_i=j\); for an even site \(i=2j\), direct left two with \(c_i=a-j+1\). The net outward coefficient at each interior is one, and the incoming coefficient at each endpoint is \(a\). Index target edges by their smaller endpoint. The first edge of each link has odd index; on any odd edge the coefficients of the two departing links sum to \(a+1\). On each even edge the incoming link coefficients sum to \(a\), including the end edges.

Let \(B\) be the number of source vertices of degree at least three. Their total positive weight is \(P=L-2\), since the total degree surplus of a tree is \(-2\). Assume \(L\ge3\) and put \(r=-B/P\), so \(-1\le r<0\). Use
\[
 \alpha=\frac{2E}{m(E-r)},\qquad
 q_o=\frac{E+rm}{m(E-r)},\qquad q_e=\frac{E-rm}{m(E-r)} .
\]
When \(E>m\) these are positive, and \(\sum q=aq_o+(a+1)q_e=1\). Choose a baseline target edge with these probabilities. Independently orient the source bipartition classes fairly onto the endpoints of that edge, for a baseline homomorphism. Its expected surplus at any target site is minus the sum of its incident baseline edge probabilities, since the source's two classes together have surplus \(-2\).

For a link from \(i\) to \(j\) with \(|j-i|=2\), perform two different operations, on disjoint baseline-edge types:
* On the odd first edge of the link, move leaves at \(i\) to \(j\) with conditional probability \(2(\alpha c_i/2)/(q_o L)\). This transports negative charge of expected size \(\alpha c_i/2\) from \(i\) to \(j\). Both directions on a selected odd edge can be carried out simultaneously: no two leaves of a tree with \(E\ge3\) are adjacent. Their original neighbor stays at the intermediate site. Fair orientation puts \(L/2\) leaves there on average before the choice.
* On the even second edge of the link, use reverse transport of positive charge from \(j\) to \(i\). Independently of orientation, choose at most one of the two endpoints of the selected even edge. For the reverse direction of the link with endpoint \(j\), give this choice probability \(2(\alpha c_i/2)/(q_eP)\). Move every branch vertex currently at \(j\) back through the intermediate site to \(i\). Only one source bipartition class moves, so moved vertices are independent and all their neighbors remain at the intermediate site. The expected positive weight there before the move, averaged over fair orientation, is \(P/2\). The two choice probabilities sum to at most one provided \(q_eP/2\ge\alpha a/2\); choose neither with any leftover probability.

Both operations give the same surplus correction (positive at \(i\), negative at \(j\)), totaling \(\alpha c_i\) for the link. A leaf moves one edge load per unit charge. For the reverse moves the expected ratio is \(\sum_{\deg v\ge3}\deg v/P=(P+2B)/P\), since the endpoint choice is independent of orientation, not weighted by its random class's charge. Consequently the combined load transferred from the odd to the even edge is
\[
 \frac{\alpha c_i}2\left(1-\frac{P+2B}{P}\right)=r\alpha c_i.
\]
This may be negative. The odd edge loses load \(r\alpha(a+1)\) and the even edge gains \(r\alpha a\); with the baseline recipes these correct the expected load to \(E/m\) on every edge. Interior surplus is \(-q_o-q_e+\alpha=0\). Endpoint surplus is \(-q_e-\alpha a=-1\), which is allowed.

The leaf probabilities are at most one provided \(q_oL/2\ge\alpha a/2\). Together with the reverse-choice condition the two exact sufficient guards are
\[
 L(E+rm)\ge E(m-1),\qquad (L-2)(E-rm)\ge E(m-1).
\]
No parity imbalance assumption has been made. If \(L\ge m+1\) and \(E\ge m(m+1)/2\), the second guard follows immediately from \(r\le0\). The first follows from \(r\ge-1\) and \((m+1)(E-m)\ge E(m-1)\).

## Universal threshold

Take \(E\ge4m^2-6m\), which is at least \(m(m+1)/2\) for odd \(m\ge3\). If \(L\ge m+1\), apply mixed transport. If \(L\le m\), apply the unchanged short-segment argument of [4105](../quadratic-even-path-threshold-4105/theorem.md), whose sufficient hypothesis is \(E\ge2m(2L-3)\). This is at most \(4m^2-6m\). The exact \(P_4\) result from the original article remains stronger in its own case; neither universal linear onset nor an optimal quadratic constant is asserted.

**Audit.** The proof was independently reconstructed from the certificate: checked one-side-only positive moves, unbiased charge-to-load ratio, both capacities, endpoint surplus and the few-leaf substitution. Run the exact integer checker with Node.js; it tests the capacity and normalization expressions on 1,223,694 parameter profiles. A separate BigInt map replay checks 10,710 actual homomorphisms on 210 branching trees, including all expected edge loads and vertex surpluses. These tests do not substitute for the analytic proof. The leaf-only construction was already in 4105 and is not claimed here; the reverse transport is the new ingredient. No external peer review.
