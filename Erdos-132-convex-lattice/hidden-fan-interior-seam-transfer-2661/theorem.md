# Hidden fan interiors in the original selected-seam count (2661)

Let a finite planar set \(S\) have \(n\) sites, with largest distances \(D>1>d\). Apart from isolates, its diameter graph has \(k\ge3\) nontrivial components, **all trees with at least two edges**. Put \(p=D^2-1,\ \delta=1-d^2\). Cuts (unit pairs of diameter isolates) are optional. Use the original active diameter word and the fan convention of [1964 §1][word] and [2602 §1][restore]: a **hidden** active site is a strictly intermediate diameter mate of some pivot, and is a leaf. Suppressing such leaves gives retained active paths. This suppression is an order description and does not delete these sites or change \(D,1,d\). A selected seam is an isolate unit to the two extreme diameter mates of its pivot. Let \(j_s\) count these sites and \(e\) count those whose pivot is terminal in its **retained** path (the two possible end pivots, counted once if the retained path has three vertices).

**Theorem.**
1. If \(\delta\le139p/200\), a selected seam at an interior retained pivot has no original \(d\)-neighbor **outside the hidden leaves**.
2. If \(\delta\le2p/3\), with the exact original saving \(\Omega\) of [2602 (3)][restore],
\[
                  \mu(d)\le n-2r'-\Omega-(j_s-e),
          \qquad r=\mu(1)-n,\quad r'=r-j_s .
\]
In particular \(2(j_s-r)\le\Omega+j_s-e\) suffices for rarity of \(d\); the diameter is a distinct rare distance. If every selected seam's retained pivot is interior, \(r\ge j_s/2\) suffices in this original deficit band.

There is no pin, cut-count, minimum, palette or order condition. Part 1 does not claim zero **full** seam degree in the presence of hidden leaves. Part 2 keeps the original hidden debit \(\Omega\), the original charge on isolate-to-hidden pairs and the original numerical band of [2602][restore]. No terminal leaf refund is claimed.

## 1. Original switch marks survive with their actual intermediate vertices

Start a lifted half-period immediately after a simultaneous advance, as in [1964 §3][word]. Its two advancing index ranges are disjoint modulo the original number of active sites: if the first cell is \((x_0,y_0)\), the half-period ends just before \((y_0,x_0+a)\), reached by a simultaneous advance, where \(a\) is the active count. The last cell is \((y_0-1,x_0+a-1)\). Simultaneous advances separate original components. The map at the end exchanges coordinates, rather than repeating a cell, so the same disjointness applies at every wrap when viewed in the appropriate lift.

By the active mark proof of [1867][marks] and [1964 §2][word], a unit pair of active sites in the **same original component** is a missing corner of two consecutive unlike single advances. A simultaneous advance, the other possible mark position, joins different components. For example, the three actual diameter cells for the single steps \(XY\) are
\[
                (i,j),\quad(i+1,j),\quad(i+1,j+1).
\]
The candidate mark is \((i,j+1)\), if its actual length is one. With disjoint tracks these are four distinct sites, and the three diameter cells give a genuine three-edge path
\[
                        i,\ j,\ i+1,\ j+1.
\]
The two middle vertices have original degree at least two, so neither can be a suppressed leaf. The \(YX\) pattern exchanges the roles. Therefore all four vertices of an actual switch path survive **if and only if its two endpoints survive**. In that case the full three-edge path survives in the induced retained graph, with its original lengths. This proves precisely the original-to-retained mark implication needed here; it does not assert that every possible switch of a tidy reduced word was marked in the original geometry.

Conversely, if two vertices are joined by a two-edge or four-edge subpath of a retained component, that same path is their unique path in the original diameter tree. They cannot be an original diameter pair or an original unit mark: within their component such a mark would give a different, three-edge original path. Their actual squared distance is therefore at most the square of the **original** third rank \(d\). No normalization of an altered set or assignment of length one to a missing slot enters.

## 2. Interior pivots have no nonhidden contact at the stated scale

Three disjoint component diameters give \(D\le2/\sqrt3\). From \(p\le1/3,\delta\le139p/200\) we get \(d^2\ge461/600,\ D^2<2d^2<1+d^2\), and \(D+d>2\), the last from \((139/200)(D+1)<3-D\). These include the needed unit-ray acute guard. Use only the local geometric part of [2602 §3][restore] for a nonhidden neighbor \(T\) of a selected seam \(Y\) at \(U\). The two extreme supports are consecutive retained centers. An actual retained active \(d\)-target has to immediately flank the support block by the original visibility/exterior and acute scan, and is within one of both supports by the two-step active bound; any inactive target is automatically within both disks. This part of the source uses the original two-step bound on its retained active polygon, its unit witnesses, and the strict acute inequality, not the cutoff for its later degree count. The height subtraction makes \(UT>YT=d\) in their lens. A nonhidden \(T\) cannot be a further diameter mate of \(U\), since its only retained diameter mates are the two actual supports; those are already unit to \(Y\). Thus a **nonhidden** \(d\)-neighbor is unit to the pivot. We do not use or infer this implication for hidden targets.

The unit intersection \(K\) is the original one. Suppressed disks are strictly redundant there, and the retained support arcs and junctions are original, by [2602 §1][restore]. Adjacent virtual seam junctions are strictly closer than \(d\) by the local signed-height comparison of [2609 v2 §4][adjacent]: its necessary scale here is
\[
       \delta\le p-2w^2,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2.
\]
Indeed \(w<p/\sqrt3,\ p\le1/3\) give \(p-2w^2>7p/9>139p/200\). Its same-side seam rays are justified by the crossing of the two actual retained outboard diameters, which have not been replaced by reduced distances. At an interior pivot its two brackets are these adjacent virtual seams, so every pivot single is strictly inside the \(d\)-disk about \(Y\) by short unit-arc clipping. Another selected seam unit to this pivot has an adjacent retained pivot and is also strictly too close. Ordinary doubles and cut arms only use the retained terminal supports of their own jumps; no hidden mate can change that incidence, since intermediate fan mates never border a simultaneous advance. A pin is never unit to the pivot.

In a retained path \(P_1,\ldots,P_t\), let \(Y\) be selected at \(P_u\) with \(3\le u\le t-2\). The only remaining nonhidden candidates are active unit-at-pivot marks in this component. By §1 such a mark is an actual switch to \(P_{u+3}\) or \(P_{u-3}\), if that site exists. For the plus case use the consecutive retained window
\[
              X_0,\ldots,X_4
              =(P_{u-1},P_u,P_{u+1},P_{u+2},P_{u+3}).
\]
These four diameters are actual original segments. Their signed directions have single-step turns in one sense in the actual retained cyclic order, or its reflection, since their retained path cells alternate the moving coordinate. Each half-turn is positive and smaller than \(\pi/6\) because its original two-step chord is below one. The needed switch \(X_1X_4\) is actual; the other switch is at most one (it is not a diameter). The two-step chords and \(X_0X_4\) are at most the original \(d\) by the unique-path argument of §1. This checks all inputs of the exact five-site exclusion in [2652 §1][five], including its original numerical cutoff; one is not using that paper's all-path whole-set theorem. It shows \(YX_4=d\) would imply \(\delta>139p/200\). Reflecting the path rules out the minus case. This proves Part 1, with no assertion about a removed hidden mate.

## 3. Insert this information in the original 2602 budget

Now use only \(\delta\le2p/3\). The exact [2602 (1)][restore] estimate is
\[
             \mu(d)\le n-2r'-\Omega-Z,\qquad
     Z=\#\{\text{selected seams with no original }d
                             \text{-neighbor outside hidden leaves}\}.
\]
The unchanged structural saving is
\[
 \Omega=k-a+b_{\rm sw}+b_{\rm leg}-B_*+2\ell+
       \sum_{\text{occupied }g}|w_g-2|+\Delta_*,
 \qquad
 \Delta_*=2(u-H_*)+\sum_{O:h_O>0}(h_O-e_O)_+ .
\]
Here \(a\) is the number of star components, \(u\) the total hidden leaves, \(h_O\) their number at pivot \(O\), \(H_*\) the number of pivots with such leaves, and \(e_O\) the number of its nonleaf extreme mates. The remaining parameters are those of 2602: missing switches \(b_{\rm sw}\), missing vacant legs \(b_{\rm leg}\), simultaneous cut steps \(\ell\), missing occupied arms \(w_g\), and \(B_*=\sum_{\text{vacant }g}f_g{\bf1}_{\{i>0,b_g=2\}}\) with \(f_g\) the unselected ordinary sides, \(i\) pins, \(b_g\) missing legs there.

The shared \(2H_*\) contact allowance in [2602 §3][restore] already pays every isolate-to-hidden \(d\)-pair, **including those with a selected seam deleted for counting**. That charge stays exactly once in the original ledger. The other restored contacts cost at most \(j_s-Z\), using the original one-nonhidden-contact bound in this range. Part 1 proves \(Z\ge j_s-e\) because all interior retained pivots are included; it does not add a separate charge or saving to \(Z\). Substituting this inequality gives Part 2 directly. The sufficiency criterion follows by writing \(r'=r-j_s\); if \(e=0\) and \(r\ge j_s/2\), nonnegativity of \(\Omega\) suffices. The diameter graph is a forest, so the diameter is rare.

Run **python3 -IB verify.py** and compare to **replay.txt**. The diagnostic enumerates finite original lifted words with repeat advances and their actual half-period exchange, checking that the intermediate switch path survives whenever its endpoints survive, and that reduced two- and four-step paths preserve their original lengths as paths. These are combinatorial candidate marks, not a numerical geometric extrapolation or a new assertion of their realizability. The analytic incidence argument and the exact public five-site certificate supply the unbounded result. No hidden/terminal restoration debit beyond the stated \(Z\) bound, priority claim, or full Erdős #132 solution is asserted.

[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[restore]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[adjacent]: https://github.com/blakestone-x/math/blob/2f132939b896b042b51e614617d324c74d8100df/Erdos-132-convex-lattice/bare-path-edge-negative-retained-surplus-full-arms-legs-2609/theorem.md
[five]: https://github.com/blakestone-x/math/blob/c0958f9e3d5179860253ec4c22f862150682cdf8/Erdos-132-convex-lattice/five-site-interior-zero-seam-multiedge-paths-2652/theorem.md
