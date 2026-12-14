# The weak cut-free original high-ratio sector with four or five bare edges at 21 sites (2765)

Let \(S\) consist of 21 distinct planar sites, and write \(D>1>d\) for its three largest distances after normalization. Let \(m\) denote its minimum and \(\mu\) its unordered-pair multiplicity. Suppose the diameter graph is a forest with \(\beta=4\) or \(5\) nontrivial components which are single edges (bare components). There may be additional nontrivial components of any shape. Assume there is no unit pair of diameter isolates (no cut). Put
\[
 p=D^2-1,\qquad \delta=1-d^2,\qquad w_*=\sqrt{D^2-1/4}-\sqrt3/2.
\]
Assume the original weak and closed high-ratio conditions
\[
       m\ge w_*,\qquad 2p/3<\delta<p,\qquad \delta/m+m\ge\sqrt3 .
\]

**Theorem.** There are two distinct realized distances each occurring on at most 21 unordered pairs. Under the original-palette conditions derived in the contradiction proof, our estimates use the minimum as the second witness outside the independent genuine star–hinge dispatch. The theorem is for exactly 21 sites in this no-cut outside high-ratio band. It does not prove the low-ratio branch, the original small deficit \(\delta\le2p/3\), any cut branch, or unrestricted order 21.

The three-bare predecessor [2738][prev] gives general hidden and minimum inequalities but closes only the defect sum of at most two under its relevant palette. [2705][sat] treats actual paths with every vacant jump singly selected, no pins or seams, and full occupied arms; no such saturation is imposed here. The cut case is independently handled at order 21 by [2381][cut], not by this theorem.

## 1. Original roster and available pins

Assume failure. The diameter is rare by acyclicity; all shorter labels are rich, including the unit. Since \(10\cdot22>210\), there are at most eight actual realized labels strictly below one. A gap \(s>2r\) between consecutive realized lengths would make distance at most \(r\) an equivalence relation: if two successive \(r\)-bound links exist, their endpoints are at distance at most \(2r<s\), hence at most \(r\). The \(r\)-pairs in each class are diametral pairs, at most the class size. This contradicts richness of \(r\), so the original successive ratios through one are at most two. This purely original-palette argument supplies the local [2629][f1] hypotheses below; no palette is counted after suppression.

Use the original cell order and definitions of [2738 §§1–3][prev]. The retained paths result from suppression of strictly intermediate original diameter mates for description only. Let \(k\) be the number of nontrivial components, \(a\) the number of retained \(P_3\)'s, \(l_1,\ldots,l_R\ge4\) the orders of the longer retained paths, and \(t=2\beta+3a+\sum l_\nu\) the retained active population. The omitted hidden mates, original pins (isolates without unit supports), original singly supported isolates and original ordinary doubles have counts \(u,i,e,j\), respectively. Here all jumps are vacant because there is no cut. The original weak bound excludes selected seams. The local two-selection estimate in [2738 §1][prev] excludes two ordinary selections at one jump by \(\delta>2p/3\). If \(z\) jumps are empty, \(j=k-z\). Write \(b\) for missing original active marks, whether legs or switches. Equation (3) of [2738][prev] gives
\[
     \mu(1)-21=\beta-\Delta,\qquad \Delta=z+b+u+i\le\beta-1,
     \qquad 21=t+u+i+e+j .                                      \tag{1}
\]
Set \(A_j=\sum_{\nu=1}^{R}(l_\nu-j)\) as in that theorem, and \(M=4a+\sum_\nu(l_\nu+1)\). Then
\[
                      e=21-3\beta-M+z-u-i.                      \tag{2}
\]

All original components being stars is dispatched by [2086][stars]. If all original components are stars or genuine four-vertex paths, apply [2157][hinge], since \(k\ge4\). A retained \(P_4\) with a hidden mate on it is not a genuine \(P_4\) for that dispatch. Thus a case left has a longer retained path, \(R\ge1\), \(k\ge\beta+1\), \(A_1\ge3,\ A_2\ge2,\ M\ge5\).

At every actual terminal pivot of a longer retained path, an original vacancy with one ordinary double, both crossed legs unit, its **actual first switch** marked, and no hidden site at that terminal pivot is forbidden by [2629][f1], with the original cell substitution of [2717 v2 §1][base]. The fourth site in that chart is the actual switch endpoint even if it is hidden at the neighboring pivot. A pin cannot release such a terminal reading. An empty vacancy or missing leg affects at most one terminus of a fixed nonstar because the two jumps are different. A missing switch can release both termini only for a common switch of a retained \(P_4\). A single hidden mate releases only its own terminal-pivot reading, not the opposite terminus. It follows that at least **two** nonpin defects are required, except if the only nonstar affected has one shared missing switch and is a genuine \(P_4\) with no hidden mate. In that exception the star–hinge theorem has already dispatched the roster (any other nonstar with a remaining full terminal would be impossible). In particular, if total nonpin defect were exactly one and furnished that shared switch, every other nonstar would have two forbidden full termini.

Thus the pins in a case left satisfy
\[
             i\le1\quad(\beta=4),\qquad i\le2\quad(\beta=5).      \tag{3}
\]
Let \(P\) count actual original minimum pairs meeting at least one pin. The pointwise argument of [2738 §4][prev] gives \(P-i\le2i\) for \(i\le2\). Its hypotheses hold with \(k\ge5\): the original high-ratio scale implies the pin cannot have an active minimum neighbor, and \(D+3m<\sqrt3\) gives at most three supported minimum neighbors per pin and forbids both of two adjacent pins having three. When they are adjacent their one internal pair is offset by at least one lost supported neighbor. This uses original supported sites, not any recoloring into unit groups.

## 2. Extra no-cut debit at unused bare supports

Assume first \(m>w_*\). The general bound of [2738 §§2–3][prev] specializes at \(q=w=0\) to
\[
                     \mu(m)-21\le z+u+(P-i)-A_1.                \tag{4}
\]
Here \(q=0\) means no occupied jumps, and \(w=0\) is its missing-arm count (not the metric threshold \(w_*\)). The bound can be strengthened by a local spare unit at each of certain bare components. Let \(G_B\) be the number of their endpoints with a nonempty group of original singly supported isolates, and set \(B_0=\#\{B\text{ bare}:G_B=0\}\). We claim the stronger bound
\[
                    \mu(m)-21\le z+u+(P-i)-A_1-B_0,\qquad
                    B_0\ge \max(0,\beta-e).                      \tag{5}
\]

Indeed [2738 §3][prev] allotted \(3+G_B\) to retained mixed minimum pairs at the two bare leaves. A mixed minimum to one of those leaves requires the isolate to be unit to its **unique actual mate**, the other endpoint of that bare edge, by [2738 §1][prev]. If \(G_B=0\), no single can furnish this contact, a pin cannot be that isolate, and no cut or seam is present. Each actual ordinary double selected at either adjacent jump is unit to at most one of this bare edge's endpoints: its two supports are the two same-shore ends at its original jump, one per component, with at most one selection per jump. It can therefore pay at most one minimum to an active leaf of this particular bare edge. There are only the two adjacent jumps, giving at most **two** relevant actual pairs instead of the allotted three. An empty adjacent jump only lowers this count.

This refund is disjoint at the pair level. A selected double at a vacancy between two bare components could be the isolate in two different mixed minimum pairs, but then the two active leaf endpoints belong to different bare components. We subtract one unit from each **component's personal upper bound**, not two units from one actual pair. The former supported–supported minimum allowance counted pairs of isolates only, the hidden signed allowance counted a hidden endpoint, and the \(A_1\) debit was on longer path allowances; none paid these bare mixed positions. Nor is there an occupied-bare surplus correction to reuse, since there are no occupied jumps. Finally each bare component with at least one nonempty group needs at least one actual single whose unique support is in that component. There are \(e\) singles in total, hence at most \(e\) such bare components. This proves (5).

At \(m=w_*\) we do **not** use the strict signed-fan bound or (5): the exact equality regime [2738 (2)][prev] directly gives
\[
           \mu(m)-21\le z+u+(P-i)-A_2-k.
\]
By (1) and (3), \(z+u+2i\le(\beta-1)+(\beta-3)=2\beta-4\), while \(A_2+k\ge2+(\beta+1)=\beta+3\). Their difference is negative for \(\beta=4,5\), so equality in the weak minimum condition is already closed.

## 3. Exact order-21 debit

Continue with \(m>w_*\). For \(\beta=4\), if \(i=0\) then \(z+u\le3\le A_1\). If \(i=1\), then \(z+u\le2\) and \(P-i\le2\), so \(A_1\ge4\) suffices. The only potentially unpaid line is \(A_1=3,\ i=1,\ z+u=2\). Here the only longer retained component is \(P_4\); it must contain a hidden mate, since otherwise the genuine star–hinge result applies. The two possibilities \((z,u)=(1,1),(0,2)\) give, by (2),
\[
              e=3-4a+z-u\le3 .
\]
Thus \(B_0\ge4-e\ge1\), and (5) pays all four. No exact claim about which singleton groups are occupied is needed.

For \(\beta=5\), (2) gives
\[
                  \beta-e=M-1-z+u+i \ge0
\]
because \(M\ge5\) and \(z\le4\). Substitute this into (5) and use \(P-i\le2i\):
\[
                 \mu(m)-21\le 2z+i-(M-1)-A_1.                  \tag{6}
\]
If \(M=5\), there is a sole retained \(P_4\) and no retained star, with \(A_1=3\). There must be at least one hidden mate on that nonstar after the hinge dispatch, so \(z+i\le3\). The right side of (6) is then at most \(6-4-3=-1\). Otherwise
\[
        (M-1)+A_1=4a+2\sum_\nu l_\nu-1\ge9:
\]
if the sum of the longer orders were four, \(M>5\) would force a retained star and the expression would instead be at least 11. Since \(z+i\le4\), the right side of (6) is at most \(8-9<0\). This proves rarity of the minimum across the nondispatched original branch, and the diameter is rare.

## Reproduction

Run \(\texttt{sha256sum -c 2765.sha256}\), then \(\texttt{python3 -IB verify.py}\) and compare \(\texttt{replay.txt}\). The exact diagnostics instantiate the order-21 population and rich-unit inequalities, enumerate the bare no-group referral roles with shared double sites at different support components, and check the equality-band debit. All geometric coverage above is analytical. The [antecedent ledger](antecedents.tsv) records immutable public sources. No novelty priority or external peer review is claimed.

[prev]: https://github.com/blakestone-x/math/blob/97358c3d2eb39fdeed00192be9d1104764219d0f/Erdos-132-convex-lattice/three-bare-high-ratio-hidden-slot-2738/theorem.md
[sat]: https://github.com/blakestone-x/math/blob/519444f425b0315635e2b50d4cfa835f3abbd793/Erdos-132-convex-lattice/closed-high-ratio-minimum-saturated-path-forests-2705/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/ten-label-weak-cuts-three-or-more-diameter-components-2381/theorem.md
[f1]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Erdos-132-convex-lattice/eight-low-f1-three-component-2629/theorem.md
[base]: https://github.com/blakestone-x/math/blob/af2118ff2a5d67416403d3ea6bb61d2c6cf7b711/Erdos-132-convex-lattice/weak-two-bare-low-ratio-single-defect-sum-split-2717/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[hinge]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md
