# Full marks with pins: an upper-band column rebate

Let \(S\) have \(n\) distinct planar sites and greatest original lengths \(D>1>d\). Put \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). Suppose the original minimum is at least \(\sqrt{D^2-1/4}-\sqrt3/2\) and the original diameter graph is a forest with \(h\ge4\) nontrivial components, one original retained path of order \(R\ge8\), and \(B\) bare (single-edge) components. Let \(i\) be the number of original pins, sites with no diameter or unit partner. All actual original switch marks, vacant legs and occupied arms are filled, with no original hidden leaves. Cuts can either be present or absent.

Put \(\Lambda=\sum_{L\ge5}(L-4)\) over original retained path orders, and let \(k\) count true three-site star pivots supporting at least two original singles.

**Theorem.** In the upper middle band \(p-2\sigma^2\le\delta<p\), if \(2i+k\le\Lambda\), two distances are rare. In particular this holds at \(n=25,26\) when \(B=2\) and there is exactly one pin, and when \(h=4,\ B=3\) with any number of pins allowed by the original unit ledger. This does not extend to missing marks/arms or hidden leaves in this paper.

### Original ledger and pin-independent slot comparisons

Suppose failure. The original six induced-edge and weak-minimum arguments of [3282][base] give \(D<26/25,\ D^2<2d^2<1+d^2\), and no actual selected seam. The band has \(\delta>2p/3\), so [3202 §3][pin] gives at most one actual ordinary double per vacancy; an occupied jump cannot have one. With \(q,g,j\) the actual occupied jumps, cut components, and ordinary doubles, and \(f=h-q-j\ge0\), the original equalities [1960][word] and [3202 (5)][pin] yield
\[
 1\le \rho=\mu(1)-n=B-i-(g-q)-f .
\]
Let \(A,C\) be the original diameter and cut endpoints, let \(F=S\setminus(A\cup C)\), and set \(a=|A|,\ c=|C|,\ s=|F|\). Then \(s=e+j+i\), where \(e\) is the number of original singles, and \(n=a+c+s\).

We use the **literal original local** upper-band slot and strip comparisons of [3288][upper]/[its appendix][appendix] and their arbitrary-bare, simultaneous-step and true-support transfer in [3289][marked]. These global theorems assume no pins, so no theorem about a reduced point set is applied. Instead we omit pin pairs from the exterior counts and verify the local inputs on the original set. A pin cannot be an active or cut endpoint, changes no facing diameter cell, arm, switch, occupied staircase, geometric witness or polygon neighbor, and cannot be any unit source of a slot. Each pin lies inside all the original active unit disks; the covering-witness arguments of the pinned sources on the whole original active lens are unchanged. The occupied mixed idle-leaf tests concern only original unit sources, ordinary fallbacks and exits, none of which can be a pin. Therefore the strip pairs have upper allowance \(c-q+q_2\) with \(q_2\le q\), and the exterior columns count only original pairs **not** incident to a pin. In each such exterior column the asserted coarse bounds and geometric incompatibilities still refer to the same genuine unit rays and neighboring original polygon vertices.

The local true-support argument of [3289][marked] applies unchanged to every actual single: at a marked interior or common-mate terminal column the strict complementary-angle comparison uses \(m_0>\sigma\), \(D\delta-p\ge-\sigma^3\), the actual exact mark and both flank lengths from that single at most \(d\). These all hold here and introduce no assumption on pins. Thus every interior is idle (also no double or fallback there), saving \(\Lambda\). Actual singles sit only at true P3 pivots. Their two slots do not compete with any ordinary double, exit or active fallback in a nonempty column as in [3288][upper]. A single cannot pay both slots by the exact reversed far/near mate comparison in [3288][upper]. Thus a nonempty column with \(e_U\) original singles costs at most \(\min(e_U,2)\), rather than \(1+e_U\). Relative to allowing one base pair in each nonempty column, the sum of extra costs is
\[
 \sum_{e_U>0}(\min(e_U,2)-1)=k,
\]
so all the disjoint exterior columns cost at most \(a-\Lambda+k\). This is the same as subtracting the exact integral rebates from the coarse \(a+e\), and does not credit a pin as a single, or a pin \(d\)-contact as a slot.

### Pins cost at most two each outside F

Every pin contributes at most two \(d\)-pairs into \(A\cup C\), in shared angular positions. Indeed [3202 §1 item 2][pin] is a local cap, independent of its low-band main theorem. Its active-target ingredient [2169][active] uses only \(h\ge3,\ \delta\le p,\ D\le\sqrt2\,d\), all present. The cut-target ingredient uses the same ray width: relative to the pin at the origin, the pairwise contact angles are at most \(\pi/2\) by the cosine rule and \(D\le\sqrt2d\), so all contact rays fit inside one such arc. If a cut target \(P\) is strictly between two actual rays \(X,T\), write \(P=s'X+t'T\), where \(0<s',t'<1,\ s'+t'>1\), by the sine rule. Its actual cut mate \(V\) has \(VP=1\) and sees all sites within one. If \(VX\le d\), then \(V\cdot X\ge |V|^2/2>0,\ V\cdot X>V\cdot P,\ V\cdot T\ge V\cdot P\). This is incompatible with \((1-t')V\cdot P\ge s'V\cdot X\). Similarly \(VT>d\); both thus equal one. This makes the two distinct circles centered at the pin and \(V\) meet at the three actual points \(X,P,T\), impossible. Hence both types of target share the at most two extreme rays. No condition \(D+d>2\) is used.

Within \(F\) all pair distances are at most \(d\), including all pin pairs with the other sites of \(F\) and one another; a unit between diameter isolates would make them cut endpoints. The planar diameter theorem gives \(\mu_F(d)\le s\). Count these pairs once, not as pin-to-polygon contacts. Adding the disjoint counts yields
\[
 \mu(d)-n\le (c-q+q_2)+(a-\Lambda+k)+2i+s-n
 \le k+2i-\Lambda .
\]
This is nonpositive under the theorem condition.

### Finite corollaries

If \(B=2,\ i=1\), the exact unit ledger gives \(\rho=1,\ g=q,\ f=0\), so \(j=h-q\). Also \(a\ge R+3h-5\) and \(c\ge2q\), hence
\[
 e=n-a-c-j-1\le n-R-4h+4-(c-q)\le6 .
\]
For \(e\le5\), \(k\le\lfloor e/2\rfloor\le2\) and \(\Lambda\ge4\), as required. If \(e=6\), all population inequalities force \(n=26,\ R=8,\ h=4,\ c=q=0,\ a=15\); the true path orders must be \((8,3,2,2)\). There is only one true P3 pivot and all six singles can only be supported there by [3289][marked]'s exact local exclusion at every other center. Hence \(k=1\), again enough.

If \(h=4,\ B=3\), the long path is the sole nonbare tree. There is no true P3 pivot, so there are no singles and \(k=0\). The original unit budget gives \(i\le B-1=2\), so \(2i+k\le4\le\Lambda\). This also includes the case of two actual pins; it asserts nothing about unmarked flags or hidden leaves.

[upper]: https://github.com/blakestone-x/math/blob/003148bbde35cff865c9ebdd663ab2ad13a98fb8/Erdos-132-convex-lattice/one-bare-upper-both-cut-statuses-3288/theorem.md
[appendix]: https://github.com/blakestone-x/math/blob/003148bbde35cff865c9ebdd663ab2ad13a98fb8/Erdos-132-convex-lattice/one-bare-upper-both-cut-statuses-3288/outside.md
[marked]: https://github.com/blakestone-x/math/blob/537a6219cc02e31de4636a6fc7a5fa639e7c4975/Erdos-132-convex-lattice/fully-marked-arbitrary-bare-upper-3289/theorem.md
[base]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[pin]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[active]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/no-active-third-distance-mark-2169/theorem.md
[word]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
